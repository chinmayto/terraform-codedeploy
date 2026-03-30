variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "nexus_url" {
  description = "Base URL of the Nexus repository"
  type        = string
}

variable "nexus_repository" {
  description = "Nexus repository name"
  type        = string
}

variable "nexus_artifact_path" {
  description = "Path to the artifact in Nexus (e.g. com/example/app/1.0.0/app-1.0.0.zip)"
  type        = string
}

variable "nexus_username_ssm_param" {
  description = "SSM parameter name storing Nexus username"
  type        = string
  default     = "/nexus/username"
}

variable "nexus_password_ssm_param" {
  description = "SSM parameter name storing Nexus password"
  type        = string
  default     = "/nexus/password"
}

variable "terraform_version" {
  description = "Terraform version to use in CodeBuild"
  type        = string
  default     = "1.7.5"
}

variable "terraform_working_dir" {
  description = "Directory inside the artifact where Terraform files reside"
  type        = string
  default     = "."
}

variable "deploy_instance_tag_key" {
  description = "EC2 tag key used to identify CodeDeploy target instances"
  type        = string
  default     = "Role"
}

variable "deploy_instance_tag_value" {
  description = "EC2 tag value used to identify CodeDeploy target instances"
  type        = string
  default     = "terraform-runner"
}

variable "pipeline_branch" {
  description = "Source branch (used if CodeCommit source is added; otherwise manual trigger)"
  type        = string
  default     = "main"
}

variable "artifact_bucket_force_destroy" {
  description = "Allow S3 bucket to be destroyed even if not empty"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}
