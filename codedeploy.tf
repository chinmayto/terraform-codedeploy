resource "aws_codedeploy_app" "terraform" {
  name             = "${local.name_prefix}-terraform-deploy"
  compute_platform = "Server"
}

resource "aws_codedeploy_deployment_group" "terraform" {
  app_name              = aws_codedeploy_app.terraform.name
  deployment_group_name = "${local.name_prefix}-deployment-group"
  service_role_arn      = aws_iam_role.codedeploy.arn

  deployment_config_name = "CodeDeployDefault.OneAtATime"

  ec2_tag_set {
    ec2_tag_filter {
      key   = var.deploy_instance_tag_key
      type  = "KEY_AND_VALUE"
      value = var.deploy_instance_tag_value
    }
  }

  auto_rollback_configuration {
    enabled = true
    events  = ["DEPLOYMENT_FAILURE"]
  }

  deployment_style {
    deployment_option = "WITHOUT_TRAFFIC_CONTROL"
    deployment_type   = "IN_PLACE"
  }
}
