
param(
    [Parameter(Mandatory = $true)]
    [string]$Deployment,

    [Parameter(Mandatory = $true)]
    [string]$Container,

    [Parameter(Mandatory = $true)]
    [string]$Namespace,

    [Parameter(Mandatory = $true)]
    [string]$Image,

    [int]$TimeoutSeconds = 120
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " CloudNative DeployX - Automated Rollback"
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "`nChecking deployment..." -ForegroundColor Yellow

kubectl get deployment $Deployment -n $Namespace

if ($LASTEXITCODE -ne 0) {
    throw "Deployment not found. Stopping automation."
}

Write-Host "`nApplying new image: $Image" -ForegroundColor Yellow

kubectl set image "deployment/$Deployment" "$Container=$Image" -n $Namespace

if ($LASTEXITCODE -ne 0) {
    throw "Unable to update deployment image."
}

Write-Host "`nMonitoring deployment rollout..." -ForegroundColor Yellow

kubectl rollout status "deployment/$Deployment" -n $Namespace "--timeout=${TimeoutSeconds}s"

if ($LASTEXITCODE -eq 0) {

    Write-Host "`nDeployment successful!" -ForegroundColor Green
    Write-Host "No rollback required." -ForegroundColor Green

}
else {

    Write-Host "`nDeployment failed!" -ForegroundColor Red
    Write-Host "Starting automatic rollback..." -ForegroundColor Yellow

    kubectl rollout undo "deployment/$Deployment" -n $Namespace

    if ($LASTEXITCODE -ne 0) {
        throw "Automatic rollback command failed."
    }

    Write-Host "`nVerifying rollback..." -ForegroundColor Yellow

    kubectl rollout status "deployment/$Deployment" -n $Namespace "--timeout=${TimeoutSeconds}s"

    if ($LASTEXITCODE -ne 0) {
        throw "Rollback verification failed. Manual investigation required."
    }

    Write-Host "`nAutomatic rollback completed successfully!" -ForegroundColor Green
}

Write-Host "`nFinal deployment status:" -ForegroundColor Cyan

kubectl get deployment $Deployment -n $Namespace
kubectl get pods -n $Namespace
