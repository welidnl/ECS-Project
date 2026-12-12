# ecs-project

Hosting the [Genea](https://github.com/genea-app/genea-app) app (a static, browser-based family tree builder that reads and saves GEDCOM files) on AWS ECS Fargate. The goal is a fully automated, reproducible deployment: infrastructure as code, containerisd app, and CI/CD with no long-lived AWS credentials.

**Live at:** [tm.welidnl.com]

![live app screenshot:](docs/Images/ecs-project-webpage-access.png) 

## Contents

- [Architecture](#architecture)
- [How it works](#how-it-works)
- [CI/CD](#cicd)
- [Repo structure](#repo-structure)
- [Setup](#setup)
- [Teardown](#teardown)
- [Tech stack](#tech-stack)

## Architecture

![Architecture diagram](docs/Images/ecs-project-architecture.drawio.png)


## How it works

- **Container:** nginx serves the static Genea app, built into an image from `docker/Dockerfile` using `nginx.conf`.
- **Compute:** a Fargate-only ECS cluster runs the task definition as a service across both AZs. No EC2 instances to manage.
- **Images:** the CI pipeline pushes tagged images to ECR. The image tag is the git commit SHA, so each push creates a new task definition revision and triggers a proper deployment.
- **DNS and TLS:** the `domain` module creates the ACM certificate, the DNS validation records, and the Route 53 alias record pointing at the ALB.
- **IAM:** the task execution role lets ECS pull images and write logs. A separate GitHub Actions role is assumed through OIDC for deployments.

## Repo structure

```
.
├── .github/workflows/   # docker.yml, terraform.yml, destroy.yml
├── app/                 # Genea app source
├── docker/              # Dockerfile
├── docs/Images/         # diagrams, screenshots
├── infrastructure/
│   ├── bootstrap/
|        ├── main.tf     # Creates the GitHub Actions OIDC role and its permissions
│        ├── provider.tf 
│   ├── modules/         
|        ├── alb/        # Application Load Balancer, target group, listeners
│        ├── domain/     # [Route 53 record + ACM certificate]
│        ├── ecr/        # Container registry for the app image
│        ├── ecs/        # ECS cluster, task definition, Fargate service
│        ├── iam/        # Task execution role, task role, GitHub Actions role
│        └── vpc/        # Network: subnets, route tables, gateways
│   ├── main.tf
│   ├── provider.tf
│   └── variables.tf
└── nginx.conf
```

## CI/CD

![CI/CD pipeline](docs/Images/ecs-project-successful-workflows.png)

Workflows live in `.github/workflows/`:

| Workflow | Purpose |
|---|---|
| `docker.yml` | Builds the Docker image and pushes it to ECR, tagged with latest and commit SHA |
| `terraform.yml` | Runs `terraform TFlint` / `validate` / `plan`/ `apply` against the infrastructure |
| `destroy.yml` | Manually triggered teardown of the whole stack |

**Authentication:** workflows authenticate to AWS with GitHub's OIDC provider and `aws-actions/configure-aws-credentials`. The workflow assumes an IAM role for the duration of the run, so there are no access keys stored in GitHub secrets.


## Setup

Set these repository variables in GitHub (Settings → Secrets and variables → Actions → Variables): `REGION`, `DOMAIN_NAME`, `PROJECT_NAME`.

Then deploy via the workflows, or locally:

```bash
cd infrastructure
terraform init
terraform apply
```

![ECS service with running tasks](docs/Images/ecs-project-running-service.png)

## Teardown

Run the **Destroy infra workflow** from the Actions tab, or `terraform destroy` locally.

## Tech stack

- **Cloud:** AWS (ECS Fargate, ECR, ALB, VPC, Route 53, IAM)
- **IaC:** Terraform (modular)
- **Containers:** Docker, nginx
- **CI/CD:** GitHub Actions with OIDC authentication

