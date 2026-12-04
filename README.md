CloudNative DeployX 🚀

End-to-End Cloud Native CI/CD and GitOps Deployment Platform

CloudNative DeployX is an end-to-end Cloud and DevOps project that demonstrates how to build, containerize, scan, publish, deploy, and monitor a Node.js application using modern DevOps tools and cloud-native technologies.

The project implements an automated CI/CD pipeline using GitHub Actions, Docker, Trivy, GitHub Container Registry, Kubernetes, Helm, and Argo CD. Prometheus and Grafana provide monitoring, dashboards, and alerting.

📌 Project Overview

The main objective of CloudNative DeployX is to demonstrate a practical DevOps workflow that automates application delivery while maintaining security, deployment reliability, and observability.

Key Features

Automated CI pipeline using GitHub Actions.

Docker-based application containerization.

Container vulnerability scanning using Trivy.

Automated Docker image publishing to GitHub Container Registry.

Kubernetes application deployment using Kind.

Helm-based application packaging and management.

GitOps continuous deployment using Argo CD.

Automated synchronization and self-healing.

Prometheus-based metrics collection.

Grafana monitoring dashboards and alert rules.

🏗️ Architecture

The project follows this deployment workflow:

flowchart TD
A[Developer] --> B[GitHub Repository]
B --> C[GitHub Actions CI/CD]
C --> D[Application Build and Test]
D --> E[Docker Image Build]
E --> F[Trivy Security Scan]
F --> G[GitHub Container Registry]
G --> H[Kubernetes Cluster - Kind]
H --> I[Helm Deployment]
J[Argo CD] --> H
B --> J
H --> K[Prometheus]
K --> L[Grafana Dashboard and Alerts]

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

The health endpoint is also used by Kubernetes readiness and liveness probes.

## CI/CD Pipeline

GitHub Actions automates the application build, security scanning, and container publishing workflow.

### Pipeline Stages

1. **Source Checkout:** GitHub Actions retrieves the latest source code.
2. **Node.js Setup:** Configures Node.js 20 and npm caching.
3. **Dependency Installation:** Installs dependencies using `npm ci`.
4. **Docker Build:** Builds the application container image.
5. **Security Scanning:** Trivy scans the Docker image for HIGH and CRITICAL vulnerabilities in operating system packages and application libraries.
6. **Registry Authentication:** Authenticates with GitHub Container Registry using the GitHub Actions token on push events.
7. **Image Tagging:** Generates `latest` and commit SHA image tags.
8. **Image Publishing:** Pushes the scanned image to GHCR on push events.

**Workflow triggers:** Pushes and pull requests targeting the `master` branch.

Pull requests run the build and security scan without publishing container images.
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

The application is managed in the deployx-gitops namespace through the Argo CD GitOps deployment.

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

Helm rollback testing.

🔁 GitOps with Argo CD

Argo CD manages the Kubernetes application using the GitHub repository as the desired source of truth.

GitOps Features

Automated synchronization.

Self-healing.

Continuous comparison of Git and cluster state.

Kubernetes deployment reconciliation.

The Argo CD application is configured with automatic synchronization and self-healing.

Pruning and deletion are disabled in the current configuration.

📊 Monitoring with Prometheus and Grafana

Prometheus collects Kubernetes and container metrics, while Grafana provides dashboards and alert management.

Grafana Dashboard

Dashboard name: CloudNative DeployX Monitoring

The dashboard contains seven panels:

Available Replicas.

Application CPU Usage.

Application Memory Usage.

Running Pods.

Pod Health.

Total Container Restarts.

Ready Application Pods.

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

📁 Project Structure

CloudNative-DeployX/
│
├── .github/
│ └── workflows/
│ └── ci.yml
│
├── cloudnative-deployx/
│ ├── Chart.yaml
│ ├── values.yaml
│ ├── .helmignore
│ └── templates/
│ ├── deployment.yaml
│ ├── service.yaml
│ ├── NOTES.txt
│ └── \_helpers.tpl
│
├── docs/
│ └── MONITORING.md
│
├── k8s/
│ ├── deployment.yaml
│ └── service.yaml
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

Node.js 20 and npm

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

See the project configuration and monitoring documentation for further details.

👨‍💻 Author

Shubhansh Sharma

GitHub: ShubhanshDed

LinkedIn: Shubhansh Sharma
