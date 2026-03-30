resource "aws_codepipeline" "terraform_deploy" {
  name     = "${local.name_prefix}-terraform-pipeline"
  role_arn = aws_iam_role.codepipeline.arn

  artifact_store {
    location = data.aws_s3_bucket.artifacts.bucket
    type     = "S3"
  }

  # ── Stage 1: Source ──────────────────────────────────────────────────────
  # Uses an S3 object as the source trigger. Drop a versioned zip into the
  # source prefix to kick off the pipeline (or swap for CodeCommit/GitHub).
  stage {
    name = "Source"

    action {
      name             = "S3Source"
      category         = "Source"
      owner            = "AWS"
      provider         = "S3"
      version          = "1"
      output_artifacts = ["source_output"]

      configuration = {
        S3Bucket             = data.aws_s3_bucket.artifacts.bucket
        S3ObjectKey          = "source/trigger.zip"
        PollForSourceChanges = "true"
      }
    }
  }

  # ── Stage 2: Fetch from Nexus & generate tfplan ──────────────────────────
  stage {
    name = "FetchAndPlan"

    action {
      name             = "NexusFetch"
      category         = "Build"
      owner            = "AWS"
      provider         = "CodeBuild"
      version          = "1"
      input_artifacts  = ["source_output"]
      output_artifacts = ["build_output"]

      configuration = {
        ProjectName = aws_codebuild_project.nexus_to_s3.name
      }
    }
  }

  # ── Stage 3: Manual approval before apply ────────────────────────────────
  stage {
    name = "Approve"

    action {
      name     = "ManualApproval"
      category = "Approval"
      owner    = "AWS"
      provider = "Manual"
      version  = "1"

      configuration = {
        CustomData = "Review the Terraform plan output in CodeBuild logs before approving."
      }
    }
  }

  # ── Stage 4: CodeDeploy runs terraform apply on the target instance ──────
  stage {
    name = "Deploy"

    action {
      name            = "TerraformApply"
      category        = "Deploy"
      owner           = "AWS"
      provider        = "CodeDeploy"
      version         = "1"
      input_artifacts = ["build_output"]

      configuration = {
        ApplicationName     = aws_codedeploy_app.terraform.name
        DeploymentGroupName = aws_codedeploy_deployment_group.terraform.deployment_group_name
      }
    }
  }
}
