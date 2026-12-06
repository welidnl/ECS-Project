# ecs-project

Hosting the [Genea](https://github.com/genea-app/genea-app) app (a static, browser-based family tree builder that reads and saves GEDCOM files) on AWS ECS Fargate. The goal is a fully automated, reproducible deployment: infrastructure as code, containerisd app, and CI/CD with no long-lived AWS credentials.

**Live at:** []

## Repo structure

```
.
├── .github/workflows/   # docker.yml, terraform.yml, destroy.yml
├── app/                 # Genea app source
├── docker/              # Dockerfile
├── docs/Images/         # diagrams, screenshots
├── infrastructure/
│   ├── modules/         
|        ├── alb/        # Application Load Balancer, target group, listeners
│        ├── domain/     # [Route 53 record + ACM certificate]
│        ├── ecr/        # Container registry for the app image
│        ├── ecs/        # ECS cluster, task definition, Fargate service
│        ├── iam/        # Task execution role, task role, GitHub Actions role
│        └── vpc/        # Network: subnets, route tables, gateways
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   └── terraform.tfvars
└── nginx.conf
```

## Setup

Set these repository variables in GitHub (Settings → Secrets and variables → Actions → Variables): `REGION`, `DOMAIN_NAME`, `PROJECT_NAME`.

Then deploy via the workflows, or locally:

```bash
cd infrastructure
terraform init
terraform apply
```

## Teardown

Run the **Destroy infra workflow** from the Actions tab, or `terraform destroy` locally.

## Tech stack

- **Cloud:** AWS (ECS Fargate, ECR, ALB, VPC, Route 53, IAM)
- **IaC:** Terraform (modular)
- **Containers:** Docker, nginx
- **CI/CD:** GitHub Actions with OIDC authentication

