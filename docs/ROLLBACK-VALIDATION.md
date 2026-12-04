

\# CloudNative DeployX – Kubernetes Rollback Validation



\## 1. Overview



CloudNative DeployX uses Kubernetes Deployment revision history to support recovery from unsuccessful application deployments.



This validation demonstrates how Kubernetes handles a failed image deployment and how an administrator can restore a previously healthy application revision.



All rollback experiments were performed in an isolated namespace to protect the main Argo CD-managed application.



\## 2. Validation Environment



| Component | Configuration |

|---|---|

| Kubernetes | Kind |

| Cluster | deployx-cluster |

| Namespace | deployx-validation |

| Deployment | deployx-probe-test |

| Container | cloudnative-deployx |

| Container Port | 4100 |

| Healthy Image | ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080 |



\## 3. Initial Deployment Verification



Before introducing a failure, the validation deployment was checked.



Command:



```powershell

kubectl get deployment deployx-probe-test -n deployx-validation

```



The deployment initially had one desired replica and one available replica.



The healthy recovery revision was identified as revision 8.



\## 4. Simulating a Failed Deployment



A deliberately invalid container image tag was introduced.



Command:



```powershell

kubectl set image deployment/deployx-probe-test cloudnative-deployx=ghcr.io/shubhanshded/cloudnative-deployx:invalid-rollback-test -n deployx-validation

```



The rollout was monitored using:



```powershell

kubectl rollout status deployment/deployx-probe-test -n deployx-validation --timeout=60s

```



The rollout timed out because Kubernetes could not pull the invalid image.



\### Observed Failure



The pod status showed:



```text

NAME                                  READY   STATUS

deployx-probe-test-55cf4544f9-hkfgv   1/1     Running

deployx-probe-test-86b5d69846-lgs6d  0/1     ErrImagePull

```



The previous healthy pod remained available while the replacement pod failed.



This demonstrated the protection provided by the Kubernetes RollingUpdate strategy.



\## 5. Identifying the Recovery Revision



Kubernetes rollout history was inspected:



```powershell

kubectl rollout history deployment/deployx-probe-test -n deployx-validation

```



Revision 8 was verified to contain:



\- The correct application image.

\- Readiness probe configured to `/health`.

\- Liveness probe configured to `/health`.



Revision 9 contained the deliberately invalid image.



\## 6. Performing the Rollback



The previously verified healthy revision was revision 8.



The rollback was executed using:



```powershell

kubectl rollout undo deployment/deployx-probe-test --to-revision=8 -n deployx-validation

```



Kubernetes confirmed:



```text

deployment.apps/deployx-probe-test rolled back

```



The rollout was then verified:



```powershell

kubectl rollout status deployment/deployx-probe-test -n deployx-validation --timeout=120s

```



Result:



```text

deployment "deployx-probe-test" successfully rolled out

```



\## 7. Recovery Verification



The restored deployment was inspected.



Command:



```powershell

kubectl describe deployment deployx-probe-test -n deployx-validation

```



Verified configuration:



\- Image: `ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080`

\- Readiness endpoint: `/health`

\- Liveness endpoint: `/health`

\- Container port: 4100



Final pod status:



```text

NAME                                  READY   STATUS    RESTARTS

deployx-probe-test-55cf4544f9-hkfgv   1/1     Running   0

```



The failed image pod was removed, and the healthy application was restored.



\## 8. Production Deployment Safety



The main application was checked after the rollback experiment.



Command:



```powershell

kubectl get pods -n deployx-gitops

```



Results:



\- Three application pods running.

\- All three pods Ready.

\- No deployment disruption from the rollback experiment.



Argo CD verification:



```powershell

kubectl get application deployx-gitops -n argocd

```



Result:



```text

NAME             SYNC STATUS   HEALTH STATUS

deployx-gitops   Synced        Healthy

```



The production GitOps deployment remained synchronized and healthy throughout the rollback experiment.



\## 9. Validation Summary



| Test | Expected Result | Status |

|---|---|---|

| Initial deployment | Healthy application | Passed |

| Invalid image deployment | ErrImagePull | Passed |

| Rollout failure detection | Timeout detected | Passed |

| Recovery revision identification | Healthy revision 8 | Passed |

| Kubernetes rollback | Previous revision restored | Passed |

| Image verification | Original image restored | Passed |

| Probe verification | Both probes healthy | Passed |

| Production isolation | Main deployment unaffected | Passed |



\## 10. Key Learnings



\- Understanding Kubernetes Deployment revision history.

\- Simulating failed container image deployments.

\- Identifying ErrImagePull errors.

\- Monitoring unsuccessful Kubernetes rollouts.

\- Performing targeted rollback to a known-good revision.

\- Verifying application recovery after rollback.

\- Protecting production workloads through isolated validation.



\## 11. Conclusion



CloudNative DeployX successfully demonstrated Kubernetes deployment rollback using a controlled failure scenario.



A deliberately invalid image caused the deployment rollout to fail. Kubernetes then successfully restored the previously verified healthy revision using `kubectl rollout undo`.



The application recovered successfully, and the main Argo CD-managed deployment remained synchronized and healthy.



