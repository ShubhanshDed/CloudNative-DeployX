# CloudNative DeployX 🚀

## End-to-End Cloud Native CI/CD and GitOps Deployment Platform

CloudNative DeployX is a hands-on Cloud and DevOps engineering project that automates the complete application delivery lifecycle — from source code and container security scanning to Kubernetes deployment, post-deployment validation, monitoring, and rollback.

The project demonstrates how modern DevOps practices work together using GitHub Actions, Docker, Kubernetes, Helm, Argo CD, Prometheus, and Grafana.

<p align="center">
  <img src="https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker&logoColor=white" />
  <img src="https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions&logoColor=white" />
  <img src="https://img.shields.io/badge/Argo_CD-GitOps-EF7B4D?logo=argo&logoColor=white" />
  <img src="https://img.shields.io/badge/Helm-Package_Manager-0F1689?logo=helm&logoColor=white" />
  <img src="https://img.shields.io/badge/Prometheus-Monitoring-E6522C?logo=prometheus&logoColor=white" />
  <img src="https://img.shields.io/badge/Grafana-Observability-F46800?logo=grafana&logoColor=white" />
</p>

---
### 📌 Project at a Glance

| Capability | Implementation |
|---|---|
| CI/CD Automation | GitHub Actions |
| Container Security | Trivy vulnerability scanning |
| GitOps Deployment | Argo CD + Helm |
| Kubernetes Deployment | 3 application replicas |
| Post-Deployment Testing | Automated smoke tests for 3 endpoints |
| Monitoring | Prometheus + Grafana |
| Observability | 10-panel Grafana dashboard |
| Reliability | Automated deployment rollback |

**Key Achievement:** Implemented an end-to-end automated delivery workflow that builds, scans, publishes, deploys, validates, and monitors a containerized application.

### ✨ Highlights

- **Automated CI/CD:** Build, scan, and publish Docker images using GitHub Actions.
- **Container Security:** Scan images with Trivy before publishing.
- **GitOps Deployment:** Automatically deploy Helm configurations through Argo CD.
- **Kubernetes Reliability:** Three application replicas, health probes, and resource management.
- **Automated Validation:** Run post-deployment smoke tests using Argo CD hooks.
- **Monitoring & Alerting:** Collect application metrics using Prometheus and visualize them in Grafana.
- **Rollback Automation:** Validate failed deployments and restore previous application versions.

### 🔎 Explore the Project

- [Architecture](#-architecture)
- [Project Screenshots](#-project-screenshots)
- [CI/CD Pipeline](#-cicd-pipeline)
- [Kubernetes Deployment](#️-kubernetes-deployment)
- [Monitoring Dashboard](#-monitoring-with-prometheus-and-grafana)
- [Deployment Rollback](#-deployment-reliability-and-rollback)

---

## 📌 Project Overview

The main objective of CloudNative DeployX is to demonstrate a practical DevOps workflow that automates application delivery while maintaining security, deployment reliability, and observability.

### Key Features

- Automated CI pipeline using GitHub Actions.
- Docker-based application containerization.
- Container vulnerability scanning using Trivy.
- Automated Docker image publishing to GitHub Container Registry (GHCR).
- Automated Helm image-tag updates through GitHub Actions.
- Kubernetes application deployment using Kind.
- Helm-based application packaging and management.
- GitOps continuous deployment using Argo CD.
- Automated synchronization and self-healing.
- Automated post-deployment smoke testing using an Argo CD PostSync hook.
- Prometheus-based application metrics collection.
- Grafana monitoring dashboards and alert rules.
- Kubernetes deployment validation and rollback automation.

---

## 🏗️ Architecture

CloudNative DeployX implements an automated CI/CD and GitOps workflow with container security, Kubernetes deployment, post-deployment validation, monitoring, and rollback capabilities.

```mermaid
flowchart TD
    A["Developer"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI/CD"]

    subgraph CI["Continuous Integration and Delivery"]
        C --> D["Install Dependencies and Build"]
        D --> E["Build Docker Image"]
        E --> F["Trivy Vulnerability Scan"]
        F --> G["Publish Image to GHCR"]
        G --> H["Update Helm Image Tag"]
    end

    H --> B

    subgraph CD["GitOps Continuous Deployment"]
        B --> I["Argo CD"]
        I --> J["Helm Chart"]
        J --> K["Kubernetes Cluster - Kind"]
        K --> L["CloudNative DeployX Pods"]
        L --> M["Readiness and Liveness Probes"]
        L --> N["Argo CD PostSync Smoke Tests"]
    end

    subgraph MON["Monitoring and Observability"]
        L --> O["Prometheus"]
        O --> P["Grafana Dashboard"]
        P --> Q["Monitoring Alerts"]
    end

    subgraph REL["Deployment Reliability"]
        R["Automated Rollback Script"]
        R -.-> K
    end

    style CI fill:#e8f1ff,stroke:#2563eb
    style CD fill:#e9f8ef,stroke:#16a34a
    style MON fill:#fff4df,stroke:#d97706
    style REL fill:#f3e8ff,stroke:#9333ea
```

## 📸 Project Screenshots

The following screenshots demonstrate the working CI/CD pipeline, GitOps deployment, Kubernetes orchestration, monitoring, and automated deployment validation.

### 1. GitHub Actions CI/CD Pipeline

Successful automated build, security scan, image publishing, and GitOps update.

![GitHub Actions Success](screenshots/github-actions-success.png)

### 2. GitHub Actions Workflow History

Workflow execution history showing successful CI/CD runs.

![GitHub Actions History](screenshots/github-actions-history.png)

### 3. Argo CD GitOps Deployment

Application health and synchronization status in Argo CD.

![Argo CD Application](screenshots/argocd-application-status.png)

### 4. Kubernetes Application Pods

Three application replicas running successfully in the Kubernetes cluster.

![Kubernetes Running Pods](screenshots/kubernetes-running-pods.png)

### 5. Grafana Monitoring Dashboard

Application and Kubernetes monitoring with CPU, memory, pod health, HTTP request rate, and response-time metrics.

![Grafana Monitoring Dashboard](screenshots/grafana-monitoring-dashboard.png)

### 6. Prometheus Target Health

Prometheus successfully scraping all three CloudNative DeployX application pods.

![Prometheus Targets](screenshots/prometheus-targets.png)

### 7. Argo CD PostSync Smoke Tests

Automated post-deployment validation completed successfully through an Argo CD PostSync hook.

![Argo CD Smoke Test Success](screenshots/argocd-smoke-test-success.png)

### Workflow Summary

1. **Source Control:** Developers push application and configuration changes to GitHub.
2. **CI/CD:** GitHub Actions builds the Docker image, scans it with Trivy, and publishes it to GHCR.
3. **GitOps:** The workflow updates the Helm image tag. Argo CD detects the Git change and synchronizes the Kubernetes deployment.
4. **Validation:** Kubernetes health probes and Argo CD PostSync smoke tests validate the deployment.
5. **Monitoring:** Prometheus collects application metrics and Grafana provides dashboards and alerts.
6. **Reliability:** A PowerShell automation script supports deployment validation and rollback on failure.

---

## 🛠️ Technologies Used

| Category                   | Technologies              |
| -------------------------- | ------------------------- |
| Application                | Node.js, Express.js       |
| Programming                | JavaScript                |
| Containerization           | Docker                    |
| CI/CD                      | GitHub Actions            |
| Security Scanning          | Trivy                     |
| Container Registry         | GitHub Container Registry |
| Orchestration              | Kubernetes, Kind          |
| Package Management         | Helm                      |
| GitOps                     | Argo CD                   |
| Monitoring                 | Prometheus                |
| Visualization and Alerting | Grafana                   |
| Version Control            | Git, GitHub               |
| Automation                 | PowerShell                |

---

## ⚙️ Application Details

The application is developed using Node.js and Express.js.

- **Application Port:** `4100`

### Available Endpoints

| Endpoint   | Description                              |
| ---------- | ---------------------------------------- |
| `/`        | Displays the application welcome message |
| `/health`  | Application health-check endpoint        |
| `/metrics` | Exposes Prometheus application metrics   |

The `/health` endpoint is used by Kubernetes readiness and liveness probes.

The `/metrics` endpoint exposes application metrics, including HTTP request and response-duration metrics, for Prometheus monitoring.

---

## 🔄 CI/CD Pipeline

GitHub Actions automates the application build, security scanning, container publishing, and GitOps image update workflow.

### Pipeline Stages

1. **Source Checkout:** GitHub Actions retrieves the latest source code.
2. **Node.js Setup:** Configures Node.js 22 and npm caching.
3. **Dependency Installation:** Installs dependencies using `npm ci`.
4. **Docker Build:** Builds the application container image.
5. **Security Scanning:** Trivy scans the Docker image for HIGH and CRITICAL vulnerabilities in operating system packages and application libraries.
6. **Registry Authentication:** Authenticates with GitHub Container Registry using the GitHub Actions token on push events.
7. **Image Tagging:** Generates `latest` and commit SHA image tags.
8. **Image Publishing:** Pushes the scanned image to GHCR on push events.
9. **GitOps Image Update:** Automatically updates the Helm image tag in `cloudnative-deployx/values.yaml` and pushes the change to the repository.

**Workflow triggers:** Pushes and pull requests targeting the `master` branch.

Pull requests run the build and security scan without publishing container images. Push events also publish the image and trigger the GitOps image update.

---

## ☸️ Kubernetes Deployment

The application is deployed to a local Kubernetes cluster created using Kind.

### Kubernetes Features Implemented

- Kubernetes Deployments.
- ClusterIP Service.
- Multiple application replicas.
- Readiness probes.
- Liveness probes.
- Resource requests and limits.
- Replica scaling.
- Pod recovery and self-healing.
- Automated deployment health verification.

The primary GitOps-managed application runs in the `deployx-gitops` namespace through Argo CD.

---

## 📦 Helm

Helm is used to package and manage the Kubernetes application deployment.

The Helm chart is maintained in:

```text
cloudnative-deployx/
```

### Helm Capabilities Used

- Configurable replica count.
- Container image configuration.
- Application resource requests and limits.
- Readiness and liveness probes.
- Helm installation and upgrades.
- Deployment configuration through `values.yaml`.
- PostSync smoke-test Job template.

---

## 🔁 GitOps with Argo CD

Argo CD manages the Kubernetes application using the GitHub repository as the desired source of truth.

### GitOps Features

- Automated synchronization.
- Self-healing.
- Continuous comparison of Git and cluster state.
- Kubernetes deployment reconciliation.
- Automated deployment through Helm chart synchronization.

The Argo CD application is configured with automatic synchronization and self-healing.

Pruning and deletion are disabled in the current configuration.

### Automated Post-Deployment Smoke Testing

CloudNative DeployX implements automated smoke testing using a Kubernetes Job configured as an Argo CD PostSync hook.

After the application resources have been synchronized and the Deployment becomes healthy, Argo CD executes the smoke-test Job inside the Kubernetes cluster.

The Job validates the following endpoints:

| Test               | Validation                          |
| ------------------ | ----------------------------------- |
| Application root   | `/` responds successfully           |
| Health endpoint    | `/health` responds with status `UP` |
| Prometheus metrics | `/metrics` responds successfully    |

The Job uses `curl` to make HTTP requests to the application through its Kubernetes Service. It also includes retry handling, a deadline, and a retry limit.

**Verification:** The Argo CD sync operation successfully completed, and the PostSync Job reported `Succeeded` with the message `Reached expected number of succeeded pods`.

This provides automated post-deployment validation without requiring a GitHub-hosted runner to access the local Kind cluster.

---



## 📊 Monitoring with Prometheus and Grafana

CloudNative DeployX uses Prometheus for collecting Kubernetes and application metrics and Grafana for visualization, dashboard monitoring, and alert management. Prometheus automatically discovers application pods through Kubernetes pod annotations and scrapes metrics exposed by the application.

### Access Grafana Dashboard

Forward the Grafana service port to your local machine:

```bash
kubectl port-forward -n monitoring svc/grafana 3000:80
```

Open Grafana in your browser:

```text
http://localhost:3000
```

Log in using your configured Grafana credentials. Grafana uses Prometheus as its metrics data source.

### Grafana Dashboard

**Dashboard name:** `CloudNative DeployX Monitoring`

The dashboard contains ten panels covering application health, Kubernetes resources, and HTTP performance:

1. Available Replicas.
2. Application CPU Usage (%).
3. Application Memory Usage (MiB).
4. Running Pods.
5. Pod Health.
6. Total Container Restarts.
7. Ready Application Pods.
8. HTTP Request Rate.
9. Average HTTP Response Time (ms).
10. P95 HTTP Response Time (ms).

### Access Prometheus

Forward the Prometheus service port:

```bash
kubectl port-forward -n monitoring svc/prometheus-server 9090:80
```

Open the Prometheus interface:

```text
http://localhost:9090
```

### Verify Prometheus Targets

Open the following page:

```text
http://localhost:9090/targets
```

Ensure that the Kubernetes pod targets are in the `UP` state. The application exposes Prometheus metrics through the `/metrics` endpoint on port `4100`. Prometheus discovers these endpoints using Kubernetes pod discovery and the configured scrape annotations.

### Alert Rules

| Alert Name | Condition | Pending Period |
|---|---|---|
| `DeployX-Low-Ready-Replicas` | Ready pods below 3 | 5 minutes |
| `DeployX-High-CPU-Usage` | CPU usage above 70% | 5 minutes |

Both alert rules were tested by temporarily modifying their thresholds and verifying their transitions from Normal to Pending to Firing. The original thresholds were restored after testing.

For detailed configuration and PromQL queries, see [`docs/MONITORING.md`](docs/MONITORING.md).

> **Note:** Keep each port-forward command running in a separate terminal while accessing its corresponding dashboard.

---


## 🔄 Deployment Reliability and Rollback

CloudNative DeployX implements deployment validation and rollback mechanisms to improve application reliability and minimize downtime during failed deployments.

### Implemented Features

- Kubernetes readiness and liveness probe configuration and failure testing.
- Validation of successful and failed application deployments.
- Kubernetes rollout history inspection and revision management.
- Manual rollback using `kubectl rollout undo`.
- PowerShell-based automated deployment rollback.
- Automatic detection of failed deployment rollouts.
- Restoration and verification of the previously running application image after deployment failure.
- Verification of application availability and pod health following rollback.

### Automated Rollback Workflow

The PowerShell rollback script accepts a target deployment and image, updates the application image, and monitors rollout progress. If the deployment fails within the configured timeout, the script automatically triggers a Kubernetes rollback and verifies that the previous image has been restored successfully.

The automated rollback implementation is available at:

```text
scripts/Deploy-With-Rollback.ps1
```


### Related Documentation

- [`docs/DEPLOYMENT-VALIDATION.md`](docs/DEPLOYMENT-VALIDATION.md)
- [`docs/ROLLBACK-VALIDATION.md`](docs/ROLLBACK-VALIDATION.md)
- [`docs/AUTOMATED-ROLLBACK.md`](docs/AUTOMATED-ROLLBACK.md)

---

## 📁 Project Structure

```text
CloudNative-DeployX/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── argocd/
│   └── application.yaml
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
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
│
├── scripts/
│   └── Deploy-With-Rollback.ps1
│
├── screenshots/
│   ├── github-actions-success.png
│   ├── github-actions-history.png
│   ├── argocd-application-status.png
│   ├── argocd-smoke-test-success.png
│   ├── kubernetes-running-pods.png
│   ├── grafana-monitoring-dashboard.png
│   └── prometheus-targets.png
│
├── Dockerfile
├── server.js
├── package.json
├── package-lock.json
├── prometheus-values.yaml
├── .dockerignore
├── .gitignore
└── README.md
```

---


## 🚀 Getting Started

### Prerequisites

Install the following tools:

- Git
- Node.js 22 and npm
- Docker Desktop
- kubectl
- Kind
- Helm

Ensure Docker Desktop is running before creating or interacting with your Kind cluster.

### Verify Your Installation

Run the following commands to verify that the required tools are installed:

```bash
git --version
node --version
npm --version
docker --version
docker compose version
kubectl version --client
kind version
helm version
```

For the complete CI/CD workflow, you also need a GitHub account with permission to use GitHub Actions and GitHub Container Registry.

### 1. Clone the Repository

```bash
git clone https://github.com/ShubhanshDed/CloudNative-DeployX.git
cd CloudNative-DeployX
```

### 2. Install Dependencies

```bash
npm ci
```

### 3. Run the Application Locally

Start the application:

```bash
npm start
```

Open the application:

```text
http://localhost:4100
```

Check application health:

```text
http://localhost:4100/health
```

Check Prometheus metrics:

```text
http://localhost:4100/metrics
```

Keep the application terminal running while testing these endpoints.
After testing the local endpoints, stop the application using `Ctrl+C` before building and running the Docker container.

### 4. Build and Run the Docker Image

Build the image:

```bash
docker build -t cloudnative-deployx:latest .
```

Run the container:

```bash
docker run --rm -p 4100:4100 cloudnative-deployx:latest
```

#### Verify Docker Container

Open another terminal and test the application:

```powershell
curl.exe http://localhost:4100/
curl.exe http://localhost:4100/health
curl.exe http://localhost:4100/metrics
```

Expected results:

- `/` returns the application welcome message.
- `/health` returns application status `UP`.
- `/metrics` exposes Prometheus application metrics.

Keep the container terminal running while performing these tests.
After completing the Docker tests, stop the container using `Ctrl+C` before proceeding to the Kubernetes deployment.

### 5. Create a Local Kubernetes Cluster

Create a local Kubernetes cluster using Kind:

```bash
kind create cluster --name deployx-cluster
```

Verify the cluster:

```bash
kubectl cluster-info --context kind-deployx-cluster
kubectl get nodes
kubectl wait --for=condition=Ready nodes --all --timeout=120s
```

Verify the active Kubernetes context:

```bash
kubectl config current-context
```

Expected context:

```text
kind-deployx-cluster
```

Confirm that the node status is `Ready` before proceeding.

>> **Note:** If a Kind cluster named `deployx-cluster` already exists, skip the `kind create cluster` command and proceed directly to the verification commands.

### 6. Deploy the Application Using Helm

The following commands demonstrate a standalone Helm deployment, separate from the primary Argo CD-managed deployment.
> **Note:** This standalone Helm deployment is intended for testing. The primary project deployment is managed separately through Argo CD in the `deployx-gitops` namespace.

Install the Helm chart:

```bash
helm upgrade --install deployx ./cloudnative-deployx --namespace deployx --create-namespace
```

Verify the deployment:

```bash
kubectl get pods -n deployx
kubectl get services -n deployx
```

Access the application through port forwarding:

```bash
kubectl port-forward -n deployx svc/deployx-cloudnative-deployx 4100:4100
```

Open:

```text
http://localhost:4100
```
After verifying the standalone Helm deployment, stop the port-forward using `Ctrl+C` before proceeding to the Argo CD deployment.

### 7. GitOps Deployment with Argo CD

The project uses Argo CD to continuously synchronize the Helm chart from the GitHub repository.

The GitOps-managed deployment uses automatic synchronization and self-healing to maintain the desired Kubernetes state.

It also executes an automated PostSync smoke-test Job after successful application deployment.

### Install Argo CD

Argo CD is installed in the Kind cluster using the official Kubernetes installation manifest.

Create the Argo CD namespace:

```bash
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
```

Install Argo CD using the official manifest:

```bash
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

If the initial installation encounters an annotation size error, use server-side apply:

```bash
kubectl apply --server-side --force-conflicts -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

Wait for the Argo CD components to become ready:

```bash
kubectl wait --for=condition=Ready pods --all -n argocd --timeout=300s
```

Verify the installation:

```bash
kubectl get pods -n argocd
kubectl get services -n argocd
```

### Configure the GitOps Application

The Argo CD Application is configured using the `argocd/application.yaml` manifest included in this repository. Apply the manifest using the following command:

```bash
kubectl apply -f argocd/application.yaml
```
Verify the Application status:
```bash
kubectl get application deployx-gitops -n argocd
```

The `deployx-gitops` Argo CD Application uses the GitHub repository as its source and the `cloudnative-deployx` Helm chart for deployment.

The Application is configured with:

- **Repository:** `https://github.com/ShubhanshDed/CloudNative-DeployX`
- **Branch:** `master`
- **Path:** `cloudnative-deployx`
- **Destination namespace:** `deployx-gitops`
- **Automated sync:** Enabled
- **Self-healing:** Enabled
- **Pruning:** Disabled

#### Access the Argo CD Dashboard

Forward the Argo CD server port to your local machine:

```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

Open the Argo CD dashboard:

```text
https://localhost:8080
```

#### Retrieve the Initial Admin Password

Run the following commands in PowerShell:

```powershell
$secret = kubectl get secret argocd-initial-admin-secret -n argocd -o jsonpath="{.data.password}"
[System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secret))
```

Log in using:

- **Username:** `admin`
- **Password:** Retrieved using the command above.

> **Security:** Never publish your Argo CD password in your README, GitHub repository, screenshots, or logs. Rotate the initial password if it has been exposed.

#### Verify the GitOps Application

Check the Argo CD application status:

```bash
kubectl get application deployx-gitops -n argocd
```

Check the application pods:

```bash
kubectl get pods -n deployx-gitops
```

Expected results:

- **Sync Status:** `Synced`
- **Health Status:** `Healthy`
- **Application Pods:** 3/3 Running and Ready

> **Note:** These commands assume Argo CD is already installed in your Kind cluster and the `deployx-gitops` Application has been configured.
---

## 👨‍💻 Author

**Shubhansh Sharma**
- GitHub: [ShubhanshDed](https://github.com/ShubhanshDed)
- LinkedIn: [Shubhansh Sharma](https://linkedin.com/in/shubhansh-sharma-931051439/)
