
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Deployment,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Container,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Namespace,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Image,

    [ValidateRange(1, 3600)]
    [int]$TimeoutSeconds = 120
)

$ErrorActionPreference = "Stop"
$DeployXExitCode = 0

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " CloudNative DeployX - Safe Deployment"
Write-Host "========================================" -ForegroundColor Cyan

# 1. Check kubectl

if (-not (Get-Command kubectl -ErrorAction SilentlyContinue)) {
    throw "kubectl is not installed or is not available in PATH."
}

# 2. Retrieve existing Deployment

Write-Host "`nChecking deployment..." -ForegroundColor Yellow

$deploymentJson = & kubectl get deployment $Deployment -n $Namespace -o json 2>&1

if ($LASTEXITCODE -ne 0) {
    throw "Deployment not found or inaccessible: $Deployment"
}

try {
    $deploymentObject = ($deploymentJson -join "`n") | ConvertFrom-Json
}
catch {
    throw "Unable to read Deployment configuration."
}

# 3. Capture previous image

$containerSpec = $deploymentObject.spec.template.spec.containers |
    Where-Object { $_.name -eq $Container } |
    Select-Object -First 1

if (-not $containerSpec) {
    throw "Container '$Container' was not found."
}

$PreviousImage = $containerSpec.image

if ([string]::IsNullOrWhiteSpace($PreviousImage)) {
    throw "Unable to determine previous container image."
}

Write-Host "`nPrevious image: $PreviousImage" -ForegroundColor Cyan
Write-Host "Requested image: $Image" -ForegroundColor Cyan

if ($PreviousImage -eq $Image) {
    Write-Host "`nRequested image is already deployed." -ForegroundColor Yellow
    Write-Host "No deployment change required." -ForegroundColor Green

    kubectl get deployment $Deployment -n $Namespace

    if ($LASTEXITCODE -ne 0) {
        throw "Unable to retrieve Deployment status."
    }

    $global:LASTEXITCODE = 0
    return
}

# 4. Apply new image

Write-Host "`nApplying new image..." -ForegroundColor Yellow

kubectl set image "deployment/$Deployment" "$Container=$Image" -n $Namespace

if ($LASTEXITCODE -ne 0) {
    throw "Unable to update Deployment image."
}

# 5. Monitor rollout

Write-Host "`nMonitoring deployment rollout..." -ForegroundColor Yellow

kubectl rollout status "deployment/$Deployment" -n $Namespace "--timeout=${TimeoutSeconds}s"

$RolloutExitCode = $LASTEXITCODE

if ($RolloutExitCode -eq 0) {

    Write-Host "`nDeployment successful!" -ForegroundColor Green
    Write-Host "No rollback required." -ForegroundColor Green

    $DeployXExitCode = 0
}
else {

    # 6. Roll back failed deployment

    Write-Host "`nDeployment failed!" -ForegroundColor Red
    Write-Host "Restoring previous Deployment revision..." -ForegroundColor Yellow

    kubectl rollout undo "deployment/$Deployment" -n $Namespace

    if ($LASTEXITCODE -ne 0) {
        throw "Rollback command failed. Manual investigation required."
    }

    # 7. Verify rollback rollout

    Write-Host "`nVerifying rollback rollout..." -ForegroundColor Yellow

    kubectl rollout status "deployment/$Deployment" -n $Namespace "--timeout=${TimeoutSeconds}s"

    if ($LASTEXITCODE -ne 0) {
        throw "Rollback rollout verification failed."
    }

    # 8. Verify previous image restoration

    Write-Host "`nChecking restored image..." -ForegroundColor Yellow

    $restoredJson = & kubectl get deployment $Deployment -n $Namespace -o json 2>&1

    if ($LASTEXITCODE -ne 0) {
        throw "Unable to retrieve Deployment after rollback."
    }

    $restoredObject = ($restoredJson -join "`n") | ConvertFrom-Json

    $restoredContainer = $restoredObject.spec.template.spec.containers |
        Where-Object { $_.name -eq $Container } |
        Select-Object -First 1

    if (-not $restoredContainer -or $restoredContainer.image -ne $PreviousImage) {
        throw "Rollback image verification failed. Expected: $PreviousImage"
    }

    Write-Host "`nPrevious image restored successfully!" -ForegroundColor Green
    Write-Host "Restored image: $($restoredContainer.image)" -ForegroundColor Green

    Write-Host "`nDeployment failed, but rollback succeeded." -ForegroundColor Yellow

    # Exit code 3 means deployment failed but recovery succeeded.
    $DeployXExitCode = 3
}

# 9. Display final status

Write-Host "`nFinal deployment status:" -ForegroundColor Cyan

kubectl get deployment $Deployment -n $Namespace

if ($LASTEXITCODE -ne 0) {
    throw "Unable to retrieve final Deployment status."
}

kubectl get pods -n $Namespace

if ($LASTEXITCODE -ne 0) {
    throw "Unable to retrieve final Pod status."
}

Write-Host "`nDeployment automation finished." -ForegroundColor Green

$global:LASTEXITCODE = $DeployXExitCode

Write-Host "Final automation exit code: $DeployXExitCode" -ForegroundColor Cyan
