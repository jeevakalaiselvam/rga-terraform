terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "deployment_record" {
  filename = "/tmp/rga-deployment.txt"
  content  = <<-EOT
    RGA Deployment Record
    =====================
    App Version : ${var.app_version}
    Environment : ${var.environment}
    Deployed At : ${var.deployed_at}
    Status      : SUCCESS
  EOT
}

output "deployment_file" {
  description = "Path to the deployment record file"
  value       = local_file.deployment_record.filename
}