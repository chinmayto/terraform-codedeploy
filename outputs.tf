output "pipeline_name" {
  description = "CodePipeline name"
  value       = aws_codepipeline.terraform_deploy.name
}

output "artifact_bucket" {
  description = "S3 bucket used for pipeline artifacts"
  value       = data.aws_s3_bucket.artifacts.bucket
}

output "codebuild_project" {
  description = "CodeBuild project name"
  value       = aws_codebuild_project.nexus_to_s3.name
}

output "codedeploy_app" {
  description = "CodeDeploy application name"
  value       = aws_codedeploy_app.terraform.name
}

output "codedeploy_deployment_group" {
  description = "CodeDeploy deployment group name"
  value       = aws_codedeploy_deployment_group.terraform.deployment_group_name
}
