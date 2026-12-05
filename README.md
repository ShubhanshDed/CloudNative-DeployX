CloudNative DeployX 🚀

End-to-End Cloud Native CI/CD and GitOps Deployment Platform

CloudNative DeployX is an end-to-end Cloud and DevOps project that demonstrates how to build, containerize, scan, publish, deploy, validate, and monitor a Node.js application using modern DevOps tools and cloud-native technologies.

The project implements an automated CI/CD pipeline using GitHub Actions, Docker, Trivy, GitHub Container Registry, Kubernetes, Helm, and Argo CD. Prometheus and Grafana provide monitoring, dashboards, and alerting.

📌 Project Overview

The main objective of CloudNative DeployX is to demonstrate a practical DevOps workflow that automates application delivery while maintaining security, deployment reliability, and observability.

Key Features

Automated CI pipeline using GitHub Actions.

Docker-based application containerization.

Container vulnerability scanning using Trivy.

Automated Docker image publishing to GitHub Container Registry.

Automated Helm image-tag updates through GitHub Actions.

Kubernetes application deployment using Kind.

Helm-based application packaging and management.

GitOps continuous deployment using Argo CD.

Automated synchronization and self-healing.

Automated post-deployment smoke testing using an Argo CD PostSync hook.

Prometheus-based application metrics collection.

Grafana monitoring dashboards and alert rules.

Kubernetes deployment validation and rollback automation.

🏗️ Architecture

The project follows this deployment workflow:

flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions CI/CD]
    C --> D[Install Dependencies and Build]
    D --> E[Docker Image Build]
    E --> F[Trivy Security Scan]
    F --> G[Publish Image to GHCR]
    G --> H[Update Helm Image Tag]
    H --> B
    B --> I[Argo CD GitOps]
    I --> J[Kubernetes Cluster - Kind]
    J --> K[Application Deployment]
    K --> L[Deployment Health Check]
    L --> M[Argo CD PostSync Smoke Tests]
    J --> N[Prometheus]
    N --> O[Grafana Dashboards and Alerts]

🛠️ Technologies Used

Category

Technologies

Application

Node.js, Express.js

Programming

JavaScript

Containerization

Docker

CI/CD

GitHub Actions

Security Scanning

Trivy

Container Registry

GitHub Container Registry

Orchestration

Kubernetes, Kind

Package Management

Helm

GitOps

Argo CD

Monitoring

Prometheus

Visualization and Alerting

Grafana

Version Control

Git, GitHub

⚙️ Application Details

The application is developed using Node.js and Express.js.

Application Port: 4100

Available Endpoints

Endpoint

Description

/

Displays the application welcome message

/health

Application health-check endpoint

/metrics

Exposes Prometheus application metrics

The /health endpoint is used by Kubernetes readiness and liveness probes.

The /metrics endpoint exposes application metrics, including HTTP request and response-duration metrics, for Prometheus monitoring.

🔄 CI/CD Pipeline

GitHub Actions automates the application build, security scanning, container publishing, and GitOps image update workflow.

Pipeline Stages

Source Checkout: GitHub Actions retrieves the latest source code.

Node.js Setup: Configures Node.js 22 and npm caching.

Dependency Installation: Installs dependencies using npm ci.

Docker Build: Builds the application container image.

Security Scanning: Trivy scans the Docker image for HIGH and CRITICAL vulnerabilities in operating system packages and application libraries.

Registry Authentication: Authenticates with GitHub Container Registry using the GitHub Actions token on push events.

Image Tagging: Generates latest and commit SHA image tags.

Image Publishing: Pushes the scanned image to GHCR on push events.

GitOps Image Update: Automatically updates the Helm image tag in cloudnative-deployx/values.yaml and pushes the change to the repository.

Workflow triggers: Pushes and pull requests targeting the master branch.

Pull requests run the build and security scan without publishing container images. Push events also publish the image and trigger the GitOps image update.

☸️ Kubernetes Deployment

The application is deployed to a local Kubernetes cluster created using Kind.

Kubernetes Features Implemented

Kubernetes Deployments.

ClusterIP Service.

Multiple application replicas.

Readiness probes.

Liveness probes.

Resource requests and limits.

Replica scaling.

Pod recovery and self-healing.

Automated deployment health verification.

The primary GitOps-managed application runs in the deployx-gitops namespace through Argo CD.

📦 Helm

Helm is used to package and manage the Kubernetes application deployment.

The Helm chart is maintained in:

cloudnative-deployx/

Helm Capabilities Used

Configurable replica count.

Container image configuration.

Application resource requests and limits.

Readiness and liveness probes.

Helm installation and upgrades.

Deployment configuration through values.yaml.

PostSync smoke-test Job template.

🔁 GitOps with Argo CD

Argo CD manages the Kubernetes application using the GitHub repository as the desired source of truth.

GitOps Features

Automated synchronization.

Self-healing.

Continuous comparison of Git and cluster state.

Kubernetes deployment reconciliation.

Automated deployment through Helm chart synchronization.

The Argo CD application is configured with automatic synchronization and self-healing.

Pruning and deletion are disabled in the current configuration.

Automated Post-Deployment Smoke Testing

CloudNative DeployX implements automated smoke testing using a Kubernetes Job configured as an Argo CD PostSync hook.

After the application resources have been synchronized and the Deployment becomes healthy, Argo CD executes the smoke-test Job inside the Kubernetes cluster.

The Job validates the following endpoints:

Test

Validation

Application root

/ responds successfully

Health endpoint

/health responds with status UP

Prometheus metrics

/metrics responds successfully

The Job uses curl to make HTTP requests to the application through its Kubernetes Service.

It also includes retry handling, a deadline, and a retry limit.

Verification: The Argo CD sync operation successfully completed, and the PostSync Job reported Succeeded with the message Reached expected number of succeeded pods.

This provides automated post-deployment validation without requiring a GitHub-hosted runner to access the local Kind cluster.

📊 Monitoring with Prometheus and Grafana

Prometheus collects Kubernetes and application metrics, while Grafana provides dashboards and alert management.

Grafana Dashboard

Dashboard name: CloudNative DeployX Monitoring

The dashboard contains ten panels:

Available Replicas.

Application CPU Usage (%).

Application Memory Usage (MiB).

Running Pods.

Pod Health.

Total Container Restarts.

Ready Application Pods.

HTTP Request Rate.

Average HTTP Response Time (ms).

P95 HTTP Response Time (ms).

Alert Rules

Alert Name

Condition

Pending Period

DeployX-Low-Ready-Replicas

Ready pods below 3

5 minutes

DeployX-High-CPU-Usage

CPU usage above 70%

5 minutes

Both alert rules were tested by temporarily modifying their thresholds and verifying their transitions from Normal to Pending to Firing.

The original thresholds were restored after testing.

For detailed configuration and PromQL queries, see:

docs/MONITORING.md

🔄 Deployment Reliability and Rollback

The project includes deployment validation and rollback capabilities.

Implemented Features

Kubernetes readiness and liveness probe testing.

Validation of failed application deployments.

Kubernetes rollout history inspection.

Manual rollback using kubectl rollout undo.

PowerShell-based automated deployment rollback.

Verification that the previous application image is restored after a failed deployment.

The automated rollback script is available at:

scripts/Deploy-With-Rollback.ps1

Related documentation:

docs/DEPLOYMENT-VALIDATION.md

docs/ROLLBACK-VALIDATION.md

docs/AUTOMATED-ROLLBACK.md

📁 Project Structure

CloudNative-DeployX/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── cloudnative-deployx/
│   ├── Chart.yaml
│   ├── values.yaml
│   ├── .helmignore
│   └── templates/
│       ├── deployment.yaml
│       ├── service.yaml
│       ├── smoke-test.yaml
│       ├── NOTES.txt
│       └── _helpers.tpl
│
├── docs/
│   ├── MONITORING.md
│   ├── DEPLOYMENT-VALIDATION.md
│   ├── ROLLBACK-VALIDATION.md
│   └── AUTOMATED-ROLLBACK.md
│
├── scripts/
│   └── Deploy-With-Rollback.ps1
│
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
│
├── Dockerfile
├── server.js
├── package.json
├── package-lock.json
├── prometheus-values.yaml
├── .dockerignore
├── .gitignore
└── README.md

🚀 Getting Started

Prerequisites

Install the following tools:

Git

Node.js 22 and npm

Docker Desktop

kubectl

Kind

Helm

1. Clone the Repository

git clone https://github.com/ShubhanshDed/CloudNative-DeployX.git

cd CloudNative-DeployX

2. Install Dependencies

npm ci

3. Run the Application Locally

npm start

Open the application:

http://localhost:4100

Check application health:

http://localhost:4100/health

Check Prometheus metrics:

http://localhost:4100/metrics

4. Build and Run the Docker Image

Build the image:

docker build -t cloudnative-deployx:latest .

Run the container:

docker run --rm -p 4100:4100 cloudnative-deployx:latest

5. Create a Local Kubernetes Cluster

Create a Kind cluster:

kind create cluster --name deployx-cluster

Verify the cluster:

kubectl get nodes

6. Deploy the Application Using Helm

The following commands demonstrate a standalone Helm deployment, separate from the primary Argo CD-managed deployment.

Install the Helm chart:

helm upgrade --install deployx ./cloudnative-deployx --namespace deployx --create-namespace

Verify the deployment:

kubectl get pods -n deployx
kubectl get services -n deployx

Access the application through port forwarding:

kubectl port-forward -n deployx svc/deployx-cloudnative-deployx 4100:4100

Open:

http://localhost:4100

7. GitOps Deployment with Argo CD

The project also uses Argo CD to synchronize the Helm chart from the GitHub repository.

The GitOps-managed deployment uses automatic synchronization and self-healing to maintain the desired Kubernetes state.

It also executes an automated PostSync smoke-test Job after successful application deployment.

👨‍💻 Author

Shubhansh Sharma

GitHub: ShubhanshDed

LinkedIn: Shubhansh Sharma