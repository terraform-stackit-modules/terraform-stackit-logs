module "instance" {
  source = "./modules/instance"

  create_instance = var.create_instance
  project_id      = var.project_id
  region          = var.region
  display_name    = var.display_name
  retention_days  = var.retention_days
  description     = var.description
  acl             = var.acl
}

module "access_token" {
  source = "./modules/access-token"

  project_id    = var.project_id
  region        = var.region
  instance_id   = var.create_instance ? module.instance.instance_id : var.instance_id
  access_tokens = var.access_tokens
}
