resource "aws_codebuild_project" "nexus_to_s3" {
  name          = "${local.name_prefix}-nexus-fetch"
  description   = "Fetches Terraform artifact from Nexus and stages it in S3"
  service_role  = aws_iam_role.codebuild.arn
  build_timeout = 20

  artifacts {
    type = "CODEPIPELINE"
  }

  environment {
    compute_type                = "BUILD_GENERAL1_SMALL"
    image                       = "aws/codebuild/standard:7.0"
    type                        = "LINUX_CONTAINER"
    image_pull_credentials_type = "CODEBUILD"

    environment_variable {
      name  = "NEXUS_URL"
      value = var.nexus_url
    }

    environment_variable {
      name  = "NEXUS_REPO"
      value = var.nexus_repository
    }

    environment_variable {
      name  = "NEXUS_ARTIFACT_PATH"
      value = var.nexus_artifact_path
    }

    environment_variable {
      name  = "ARTIFACT_BUCKET"
      value = data.aws_s3_bucket.artifacts.bucket
    }

    environment_variable {
      name  = "TF_VERSION"
      value = var.terraform_version
    }

    environment_variable {
      name  = "TF_WORKING_DIR"
      value = var.terraform_working_dir
    }

    environment_variable {
      name  = "NEXUS_USERNAME_PARAM"
      value = var.nexus_username_ssm_param
    }

    environment_variable {
      name  = "NEXUS_PASSWORD_PARAM"
      value = var.nexus_password_ssm_param
    }
  }

  source {
    type      = "CODEPIPELINE"
    buildspec = file("${path.module}/buildspec.yml")
  }

  logs_config {
    cloudwatch_logs {
      group_name  = "/aws/codebuild/${local.name_prefix}-nexus-fetch"
      stream_name = "build"
    }
  }
}
