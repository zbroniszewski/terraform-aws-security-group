module "label_security_group" {
  count   = local.enabled ? 1 : 0
  source  = "cloudposse/label/null"
  version = "0.25.0"
  context = module.this.context
}

resource "aws_security_group" "default" {
  count       = local.enabled ? 1 : 0
  name_prefix = module.label_security_group[0].id
  description = var.description
  vpc_id      = var.vpc_id

  lifecycle {
    create_before_destroy = true
  }

  timeouts {
    create = "5m"
    delete = "5m"
  }

  tags = module.label_security_group[0].tags
}
