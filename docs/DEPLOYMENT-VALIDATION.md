# CloudNative DeployX – Kubernetes Deployment Validation



## 1. Overview



CloudNative DeployX uses Kubernetes health probes to validate application availability and container health.



Readiness and liveness probes help Kubernetes detect unhealthy application instances and maintain reliable deployments.



These tests were performed in a separate Kubernetes namespace to avoid disrupting the main Argo CD-managed application.



## 2. Validation Environment



| Component | Configuration |

|---|---|

| Kubernetes | Kind |

| Cluster | deployx-cluster |

| Namespace | deployx-validation |

| Deployment | deployx-probe-test |

| Container Port | 4100 |

| Application Image | ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080 |

| Health Endpoint | /health |

| Failure Endpoint | /health-fail |



## 3. Readiness Probe Validation



### Objective



Verify that Kubernetes removes an unhealthy application pod from service endpoints without restarting its container.



### Configuration



The readiness probe was temporarily configured with an invalid endpoint:



\- Path: `/health-fail`

\- Port: `4100`

\- Failure response: HTTP 404



### Result



Kubernetes reported:



```text

Readiness probe failed:

HTTP probe failed with statuscode: 404


