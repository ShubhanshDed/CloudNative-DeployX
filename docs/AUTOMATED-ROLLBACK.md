# CloudNative DeployX - Automated Deployment Rollback

## 1. Overview

CloudNative DeployX includes a PowerShell-based automated Kubernetes deployment and rollback mechanism.

The script captures the currently deployed container image, applies the requested image, monitors the rollout, and automatically restores the previous Deployment revision if the rollout fails.

It also avoids unnecessary deployments when the requested image is already running and verifies that the previous image has been restored after rollback.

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

### Parameters

| Parameter | Description |
|---|---|
| Deployment | Kubernetes Deployment name |
| Container | Container name |
| Namespace | Kubernetes namespace |
| Image | Requested container image |
| TimeoutSeconds | Maximum rollout wait time (1-3600 seconds, default 120) |

The script validates required parameters, checks kubectl availability, retrieves the existing Deployment, and captures the previous container image before making changes.

## 4. Deployment Workflow

The automation follows these steps:

1. Validate input parameters and kubectl availability.
2. Retrieve the existing Kubernetes Deployment.
3. Identify the requested container.
4. Capture the currently deployed image.
5. Skip deployment if the requested image is already deployed.
6. Apply the requested image when a change is required.
7. Monitor the Deployment rollout.
8. If the rollout fails, execute `kubectl rollout undo`.
9. Verify that the rollback rollout succeeds.
10. Retrieve the Deployment again and verify restoration of the previous image.
11. Display the final Deployment and Pod status.

## 5. Same-Image Validation

The script was tested with an image that was already deployed:

`ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080`

The script detected that the requested image matched the existing image.

Output:

- `Requested image is already deployed.`
- `No deployment change required.`

Exit code: `0`

This prevents unnecessary Deployment changes.

## 6. Successful Deployment Validation

The script was tested with the valid image:

`ghcr.io/shubhanshded/cloudnative-deployx:latest`

The previously deployed image was:

`ghcr.io/shubhanshded/cloudnative-deployx:sha-5bac080`

The image update was applied successfully, and Kubernetes completed the rollout.

Output:

- `Deployment successful!`
- `No rollback required.`

Verification:

- Deployment readiness: 1/1
- Available replicas: 1
- Pod status: Running
- Container restarts: 0
- Deployed image: `latest`

Exit code: `0`

## 7. Failure Simulation

The automatic rollback mechanism was tested using a deliberately invalid image:

`ghcr.io/shubhanshded/cloudnative-deployx:invalid-automated-rollback-test`

The test was performed against the isolated validation Deployment:

`deployx-probe-test`

Namespace:

`deployx-validation`

Kubernetes could not complete the rollout because the requested image was unavailable. The rollout timed out after the configured 60-second timeout.

## 8. Automated Recovery

The script detected the unsuccessful rollout and automatically executed:

`kubectl rollout undo deployment/deployx-probe-test -n deployx-validation`

Kubernetes successfully restored the previous Deployment revision.

The script then verified the rollback using:

`kubectl rollout status deployment/deployx-probe-test -n deployx-validation --timeout=60s`

Result:

`deployment "deployx-probe-test" successfully rolled out`

## 9. Previous Image Verification

After rollback, the script retrieved the Deployment configuration and checked whether the original image had been restored.

Previous image:

`ghcr.io/shubhanshded/cloudnative-deployx:latest`

Restored image:

`ghcr.io/shubhanshded/cloudnative-deployx:latest`

Output:

- `Previous image restored successfully!`
- `Deployment failed, but rollback succeeded.`

Exit code: `3`

Final verification:

- Deployment readiness: 1/1
- Available replicas: 1
- Pod status: Running
- Container restarts: 0
- Failed replacement Pod: Removed

## 10. Exit Code Behavior

| Exit code | Meaning |
|---|---|
| 0 | Deployment successful or requested image already deployed |
| 3 | Deployment failed, but automatic rollback succeeded |

Unexpected errors currently produce PowerShell terminating errors. A standardized process exit code for every unexpected error is not yet implemented.

## 11. Production Isolation

All automated rollback tests were performed in the isolated namespace:

`deployx-validation`

The main Argo CD-managed application was not modified by these tests.

Final production verification:

- Application replicas: 3/3 Running
- Argo CD Sync Status: Synced
- Argo CD Health Status: Healthy

## 12. Validation Summary

| Test | Result |
|---|---|
| Required parameter validation | Passed |
| Timeout range validation | Passed |
| Deployment existence check | Passed |
| Previous image detection | Passed |
| Same-image deployment skipped | Passed |
| Successful image update | Passed |
| Rollout failure detection | Passed |
| Automatic rollback execution | Passed |
| Rollback rollout verification | Passed |
| Previous image restoration | Passed |
| Exit code 0 | Passed |
| Exit code 3 | Passed |
| Failed Pod cleanup | Passed |
| Production isolation | Passed |

## 13. Conclusion

CloudNative DeployX implements automated Kubernetes deployment recovery using PowerShell and kubectl.

The script was validated through three scenarios:

1. An already-deployed image was detected without triggering an unnecessary update.
2. A valid image was deployed successfully.
3. An invalid image triggered automatic rollback, followed by successful verification of the restored image.

These tests demonstrate practical experience with Kubernetes deployment automation, rollout monitoring, failure detection, revision management, recovery verification, and workload isolation.
