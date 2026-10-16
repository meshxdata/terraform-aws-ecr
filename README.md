# terraform-aws-ecr

Creates an ECR repository with:

- Immutable image tags by default
- Vulnerability scanning on push
- KMS encryption by default (AWS managed `aws/ecr` key, or your own key via `kms_key`)
- Optional repository policy and lifecycle policy

## Usage

```hcl
module "ecr" {
  source  = "meshxdata/ecr/aws"
  version = "~> 1.0"

  name = "my-service"

  lifecycle_policy = jsonencode({
    rules = [{
      rulePriority = 1
      description  = "Expire untagged images older than 14 days"
      selection = {
        tagStatus   = "untagged"
        countType   = "sinceImagePushed"
        countUnit   = "days"
        countNumber = 14
      }
      action = { type = "expire" }
    }]
  })

  tags = {
    Environment = "dev"
  }
}
```

See [examples/](examples/) for a complete example.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Name of the ECR repository. | `string` | n/a | yes |
| image_tag_mutability | `MUTABLE` or `IMMUTABLE`. | `string` | `"IMMUTABLE"` | no |
| scan_on_push | Scan images for vulnerabilities after push. | `bool` | `true` | no |
| encryption_type | `KMS` or `AES256`. | `string` | `"KMS"` | no |
| kms_key | ARN of a customer managed KMS key. Only valid with `KMS`. | `string` | `null` | no |
| policy | JSON repository policy. | `string` | `null` | no |
| lifecycle_policy | JSON lifecycle policy. | `string` | `null` | no |
| tags | Tags to apply to the repository. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| repository_arn | The ARN of the ECR repository. |
| repository_name | The name of the ECR repository. |
| repository_url | The URL of the ECR repository. |
| registry_id | The registry ID where the repository was created. |

## Checks

CI runs `terraform fmt`, `terraform validate`, TFLint, Checkov, and Trivy on every push.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3 |
| aws | ~> 5.0 |
