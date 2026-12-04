# CloudNative DeployX – Monitoring Documentation

## 1. Overview

CloudNative DeployX uses Prometheus and Grafana to monitor the health and performance of its Kubernetes application.

The monitoring system provides visibility into application availability, pod health, CPU usage, memory consumption, container restarts, deployment replicas, and HTTP application performance.

### Monitoring Technologies

- **Prometheus:** Metrics collection and monitoring.
- **Grafana:** Monitoring dashboards and alert management.
- **Kubernetes:** Application and infrastructure metrics.
- **Helm:** Installation and configuration management.

## 2. Monitoring Architecture

The monitoring architecture consists of the following components:

1. The CloudNative DeployX application runs inside Kubernetes.
2. Kubernetes exposes application and container-related metrics.
3. Prometheus collects metrics from Kubernetes monitoring components and annotated application pods.
4. Grafana connects to Prometheus as its data source.
5. Grafana dashboards visualize the collected metrics.
6. Grafana alert rules detect configured abnormal conditions.

## 3. Prometheus Setup

Prometheus was installed using the Prometheus Community Helm chart.

### Configuration Details

| Setting            | Value                             |
| ------------------ | --------------------------------- |
| Namespace          | `monitoring`                      |
| Helm release       | `prometheus`                      |
| Helm chart         | `prometheus-community/prometheus` |
| Chart version      | `31.0.0`                          |
| Retention period   | 3 days                            |
| Persistent storage | Disabled                          |

Prometheus collects Kubernetes-related metrics, including:

- Pod information and status.
- Deployment replica information.
- Container CPU usage.
- Container memory consumption.
- Container restart counts.
- Kubernetes node metrics.

### Prometheus Access

The Prometheus dashboard can be accessed locally using port forwarding.

```bash
kubectl port-forward -n monitoring svc/prometheus-server 9090:80
```

Open:

http://localhost:9090

### Prometheus Data Validation

The following PromQL queries were used to verify metric collection.

**Check monitoring targets:**

```promql
up

```

**Check Kubernetes pod information:**

```promql
kube_pod_info
```

**Check deployment availability:**

```promql
kube_deployment_status_replicas_available
```

## 4. Grafana Setup

Grafana was installed using Helm and configured to use Prometheus as its data source.

### Configuration Details

| Setting            | Value        |
| ------------------ | ------------ |
| Namespace          | `monitoring` |
| Helm release       | `grafana`    |
| Helm chart version | `10.5.15`    |
| Service type       | `ClusterIP`  |
| Persistence        | Disabled     |
| Data source        | Prometheus   |

### Grafana Access

Grafana can be accessed locally using:

```bash
kubectl port-forward -n monitoring svc/grafana 3000:80
```

Open:

http://localhost:3000

Prometheus data source URL configured in Grafana:

```text
http://prometheus-server.monitoring.svc.cluster.local
```

## 5. Grafana Monitoring Dashboard

A dashboard named **CloudNative DeployX Monitoring** was created to visualize the application's Kubernetes health, resource utilization, and application-level performance.

The dashboard contains ten panels.

### Dashboard Panels

**1. Available Replicas**

Displays the number of available application replicas.

```promql
kube_deployment_status_replicas_available{
  namespace="deployx-gitops",
  deployment="deployx-gitops-cloudnative-deployx"
}
```

**2. Application CPU Usage**

Displays application container CPU usage as a percentage of one CPU core.

```promql
sum(
  rate(container_cpu_usage_seconds_total{
    namespace="deployx-gitops",
    container="cloudnative-deployx"
  }[5m])
) * 100
```

**3. Application Memory Usage**

Displays application memory consumption in MiB.

```promql
sum(
  container_memory_working_set_bytes{
    namespace="deployx-gitops",
    container="cloudnative-deployx"
  }
) / 1024 / 1024
```

**4. Running Pods**

Displays the number of pods in the application namespace.

```promql
count(
  kube_pod_info{
    namespace="deployx-gitops"
  }
)
```

**5. Pod Health**

Displays the number of running pods.

```promql
count(
  kube_pod_status_phase{
    namespace="deployx-gitops",
    phase="Running"
  } == 1
)
```

**6. Total Container Restarts**

Displays the total number of container restarts for the application.

```promql
sum(
  kube_pod_container_status_restarts_total{
    namespace="deployx-gitops",
    container="cloudnative-deployx"
  }
)
```

**7. Ready Application Pods**

Displays the number of ready application pods.

```promql
sum(
  kube_pod_status_ready{
    namespace="deployx-gitops",
    condition="true",
    pod=~"deployx-gitops-cloudnative-deployx-.*"
  }
)
```

**8. HTTP Request Rate**

Displays the average number of HTTP requests per second over a five-minute window.

```promql
sum(
  rate(http_requests_total{
    namespace="deployx-gitops"
  }[5m])
)
```

**9. Average HTTP Response Time**

Displays the average HTTP response duration in milliseconds.

```promql
1000 *
(
  sum(rate(http_request_duration_seconds_sum{
    namespace="deployx-gitops"
  }[5m]))
  /
  sum(rate(http_request_duration_seconds_count{
    namespace="deployx-gitops"
  }[5m]))
)
```

**10. P95 HTTP Response Time**

Displays the 95th percentile HTTP response duration in milliseconds.

```promql
1000 * histogram_quantile(
  0.95,
  sum by (le) (
    rate(http_request_duration_seconds_bucket{
      namespace="deployx-gitops"
    }[5m])
  )
)
```

### Dashboard Settings

- Dashboard refresh interval: 10 seconds.
- Default time range: Last 15 minutes.
- CPU and memory panels include configured thresholds.
- Dashboard displays application health, resource utilization, HTTP request rate, and response-time performance.

## 6. Grafana Alert Configuration

Two alert rules were created to monitor application availability and CPU usage.

### Alert 1: DeployX-Low-Ready-Replicas

**Purpose:** Detect when the number of ready application pods falls below the expected replica count.

| Setting             | Value                        |
| ------------------- | ---------------------------- |
| Alert name          | `DeployX-Low-Ready-Replicas` |
| Condition           | Ready pods below 3           |
| Pending period      | 5 minutes                    |
| Evaluation group    | `deployx-monitoring-group`   |
| Evaluation interval | 1 minute                     |

**Alert summary:**

CloudNative DeployX has fewer than 3 ready application pods.

### Alert 2: DeployX-High-CPU-Usage

**Purpose:** Detect when application CPU usage exceeds the configured threshold.

| Setting             | Value                      |
| ------------------- | -------------------------- |
| Alert name          | `DeployX-High-CPU-Usage`   |
| Condition           | CPU usage above 70         |
| Pending period      | 5 minutes                  |
| Evaluation group    | `deployx-monitoring-group` |
| Evaluation interval | 1 minute                   |

**Alert summary:**

CloudNative DeployX CPU usage is above 70%.

Both alerts use the configured Grafana notification contact point.

**Note:** An SMTP server has not been configured, so successful alert evaluation does not guarantee email delivery.

## 7. Alert Testing and Validation

Both alert rules were tested by temporarily changing their thresholds.

### Low Ready Replicas Alert

The threshold was temporarily changed from 3 to 4 while the deployment had 3 ready replicas.

The alert transitioned through:

- Normal
- Pending
- Firing

After restoring the threshold to 3, the alert returned to Normal.

### High CPU Usage Alert

The original threshold was 70.

The threshold was temporarily lowered to 0.05 while the observed CPU metric was approximately 0.1076.

The alert transitioned through:

- Normal
- Pending
- Firing

After restoring the original threshold to 70, the alert returned to Normal.

These tests verified that the configured alert rules respond to their respective conditions.

## 8. Monitoring Limitations

- Prometheus uses periodic scraping, so newly generated metrics may take time to appear.
- Grafana email notifications require SMTP configuration.
- Persistent storage is disabled for both Prometheus and Grafana.
- Monitoring data is retained for a limited period.

## 9. Application-Level Monitoring

CloudNative DeployX exposes a Prometheus metrics endpoint at `/metrics`.

The endpoint provides:

- Node.js process metrics.
- Total HTTP request count.
- HTTP request duration histogram.
- Request metrics labelled by HTTP method, route, and status code.

### Prometheus Scrape Configuration

The Helm deployment uses the following pod annotations:

```yaml
prometheus.io/scrape: "true"
prometheus.io/path: "/metrics"
prometheus.io/port: "4100"
```

Prometheus discovers annotated Kubernetes pods and periodically scrapes their metrics endpoints.

### Application Metrics Validation

The application metrics endpoint was verified through Prometheus.

The following PromQL queries were used:

**HTTP Request Count:**

```promql
http_requests_total{namespace="deployx-gitops"}
```

**HTTP Request Duration Count:**

```promql
http_request_duration_seconds_count{namespace="deployx-gitops"}
```

Three application pods were successfully discovered and scraped by Prometheus.

Test traffic was generated by sending 50 health-check requests to the application.

### Grafana Application Dashboard

Three application-level panels were added to the CloudNative DeployX Monitoring dashboard:

1. **HTTP Request Rate:** Displays the average HTTP requests per second over a five-minute window.
2. **Average HTTP Response Time:** Displays the average response duration in milliseconds.
3. **P95 HTTP Response Time:** Displays the 95th percentile response duration in milliseconds.

The dashboard now contains ten panels covering Kubernetes health, resource usage, pod availability, and application-level HTTP performance.

This confirms that application metrics are successfully collected by Prometheus and visualized in Grafana.
