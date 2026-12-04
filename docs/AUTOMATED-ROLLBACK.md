# CloudNative DeployX – Automated Deployment Rollback

## 1. Overview

CloudNative DeployX includes a PowerShell-based automated deployment rollback mechanism for Kubernetes workloads.

The automation detects unsuccessful Kubernetes Deployment rollouts and automatically restores the previous Deployment revision.

This implementation reduces manual recovery effort and helps maintain application availability during unsuccessful deployments.

## 2. Technologies Used

- PowerShell
- Kubernetes
- kubectl
- Kubernetes Deployment revision history
- Docker container images
- Kind Kubernetes cluster

## 3. Automation Script

Script location:

`scripts/Deploy-With-Rollback.ps1`

The script accepts the following parameters:

| Parameter | Description |
|---|---|
| Deployment | Kubernetes Deployment name |
| Container | Container name |
| Namespace | Kubernetes namespace |
| Image | New container image |
| TimeoutSeconds | Maximum rollout wait time |

## 4. Workflow

The automated rollback process follows these steps:

1. Check whether the Kubernetes Deployment exists.
2. Apply the requested container image.
3. Monitor the Deployment rollout.
4. Detect rollout failure or timeout.
5. Execute `kubectl rollout undo`.
6. Verify that the rollback rollout succeeds.
7. Display the final Deployment and Pod status.

## 5. Failure Simulation

The automation was tested using a deliberately invalid image:

`ghcr.io/shubhanshded/cloudnative-deployx:invalid-automated-rollback-test`

The image update was applied to the isolated validation Deployment.

Kubernetes could not pull the image, causing the rollout to time out.

## 6. Automated Recovery

The PowerShell script detected the unsuccessful rollout and automatically executed:

`kubectl rollout undo deployment/deployx-probe-test -n deployx-validation`

The rollback completed successfully.

The script then verified the recovered Deployment using:

`kubectl rollout status deployment/deployx-probe-test -n deployx-validation --timeout=120s`

Result:

`deployment "deployx-probe-test" successfully rolled out`

## 7. Recovery Verification

The final Deployment was verified with:

- Image: `ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080`
- Readiness probe: `/health`
- Liveness probe: `/health`
- Pod readiness: 1/1
- Pod status: Running
- Container restarts: 0

The failed replacement Pod was removed after rollback.

## 8. Production Isolation

The automated rollback test was performed in the isolated namespace:

`deployx-validation`

The main Argo CD-managed application was not modified.

Final production verification:

- Application replicas: 3/3 Running
- Argo CD Sync Status: Synced
- Argo CD Health Status: Healthy

## 9. Validation Summary

| Test | Result |
|---|---|
| Deployment existence check | Passed |
| Invalid image deployment | Passed |
| Rollout failure detection | Passed |
| Automatic rollback execution | Passed |
| Rollback verification | Passed |
| Healthy image restoration | Passed |
| Probe verification | Passed |
| Production isolation | Passed |
| Successful deployment | Passed |
| Unnecessary rollback avoided | Passed |

## 10. Conclusion

CloudNative DeployX successfully implemented and tested automated Kubernetes deployment rollback using PowerShell.

A deliberately invalid image caused a Deployment rollout failure. The automation detected the failure, executed Kubernetes rollback, and verified successful recovery.

The main Argo CD-managed application remained healthy throughout the experiment.

This implementation demonstrates practical experience with Kubernetes deployment management, failure detection, recovery automation, and production workload isolation.

## 11. Successful Deployment Validation

The automation was also tested using the valid application image:

`ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080`

The Deployment rollout completed successfully.

The script displayed:

- `Deployment successful!`
- `No rollback required.`

Final verification:

- Deployment readiness: 1/1
- Available replicas: 1
- Pod status: Running
- Container restarts: 0
- Rollback triggered: No

This confirms that the automation handles both successful and unsuccessful deployment scenarios correctly.