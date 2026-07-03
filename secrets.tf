resource "aws_secretsmanager_secret" "app_secret" {
  name                    = "${var.app_name}-secret-config"
  recovery_window_in_days = 0 
}

resource "aws_secretsmanager_secret_version" "app_secret_val" {
  secret_id     = aws_secretsmanager_secret.app_secret.id
  secret_string = jsonencode({
    api_key     = "SUPER_SECRET_FLASK_API_KEY"
    db_password = "production_password_example"
  })
}
