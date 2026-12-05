resource "kubernetes_persistent_volume_claim_v1" "db_data" {
  metadata {
    name = "db-data"
  }

  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }
  }

  # k3s only creates the volume once a pod uses the claim, so do not wait for it to bind here.
  wait_until_bound = false
}

resource "kubernetes_deployment_v1" "db" {
  metadata {
    name   = "db"
    labels = { app = "db" }
  }

  spec {
    replicas = 1

    strategy {
      type = "Recreate"
    }

    selector {
      match_labels = { app = "db" }
    }

    template {
      metadata {
        labels = { app = "db" }

        # Temporary compatibility exception for containerd AppArmor issue #14485.
        annotations = {
          "container.apparmor.security.beta.kubernetes.io/db" = "unconfined"
        }
      }

      spec {
        init_container {
          name  = "db-permissions"
          image = "postgres:16"

          command = ["sh", "-c", "chown -R postgres:postgres /var/lib/postgresql/data && chmod 700 /var/lib/postgresql/data"]

          security_context {
            allow_privilege_escalation = false
            run_as_user                = 0
          }

          volume_mount {
            name       = "db-data"
            mount_path = "/var/lib/postgresql/data"
          }

          resources {
            requests = {
              cpu    = "50m"
              memory = "16Mi"
            }
            limits = {
              cpu    = "100m"
              memory = "32Mi"
            }
          }
        }

        container {
          name    = "db"
          image   = "postgres:16"
          command = ["docker-entrypoint.sh"]
          args    = ["postgres", "-c", "shared_preload_libraries=pg_stat_statements"]

          port {
            container_port = 5432
          }

          security_context {
            allow_privilege_escalation = false
            run_as_user                = 999
            run_as_group               = 999
            run_as_non_root            = true
          }

          env_from {
            config_map_ref {
              name = kubernetes_config_map_v1.app_config.metadata[0].name
            }
          }

          env {
            name = "POSTGRES_PASSWORD"

            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.app_secrets.metadata[0].name
                key  = "POSTGRES_PASSWORD"
              }
            }
          }

          volume_mount {
            name       = "db-data"
            mount_path = "/var/lib/postgresql/data"
          }

          resources {
            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
          }

          readiness_probe {
            exec {
              command = ["sh", "-c", "pg_isready -U $POSTGRES_USER -d $POSTGRES_DB"]
            }

            initial_delay_seconds = 5
            period_seconds        = 5
            timeout_seconds       = 5
          }
        }

        volume {
          name = "db-data"

          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim_v1.db_data.metadata[0].name
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "db" {
  metadata {
    name = "db"
  }

  spec {
    selector = { app = "db" }

    port {
      port        = 5432
      target_port = 5432
    }
  }
}
