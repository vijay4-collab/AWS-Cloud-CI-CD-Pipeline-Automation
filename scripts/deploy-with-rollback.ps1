$ErrorActionPreference = "Stop"

$ContainerName = "aws-cicd-app"
$NewImage = $env:IMAGE_NAME
$PortMapping = "5001:5000"
$HealthUrl = "http://localhost:5001/health"

function Test-AppHealth {
    param([int]$TimeoutSeconds = 60)

    $Deadline = (Get-Date).AddSeconds($TimeoutSeconds)

    while ((Get-Date) -lt $Deadline) {
        try {
            $Response = Invoke-RestMethod -Uri $HealthUrl -TimeoutSec 5

            if ($Response.status -eq "healthy") {
                return $true
            }
        }
        catch {
            # Application may still be starting.
        }

        Start-Sleep -Seconds 3
    }

    return $false
}

if ([string]::IsNullOrWhiteSpace($NewImage)) {
    throw "IMAGE_NAME environment variable is missing."
}

Write-Host "New image: $NewImage"

$PreviousImage = docker inspect --format='{{.Config.Image}}' $ContainerName 2>$null

if ($LASTEXITCODE -ne 0) {
    $PreviousImage = $null
}

if ($PreviousImage) {
    Write-Host "Previous image: $PreviousImage"
}
else {
    Write-Host "No previous deployment found."
}

try {
    docker rm -f $ContainerName 2>$null | Out-Null

    Write-Host "Deploying new application..."

    docker run -d --restart unless-stopped --name $ContainerName -p $PortMapping $NewImage

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to start the new container."
    }

    if (Test-AppHealth -TimeoutSeconds 60) {
        Write-Host "Deployment successful. Health check passed."
        exit 0
    }

    throw "New deployment failed its health check."
}
catch {
    $DeploymentError = $_.Exception.Message

    Write-Host "Deployment failed: $DeploymentError"

    docker rm -f $ContainerName 2>$null | Out-Null

    if ($PreviousImage) {
        Write-Host "Rolling back to previous image: $PreviousImage"

        docker run -d --restart unless-stopped --name $ContainerName -p $PortMapping $PreviousImage

        if ($LASTEXITCODE -ne 0) {
            throw "Deployment failed and rollback container could not start."
        }

        if (Test-AppHealth -TimeoutSeconds 60) {
            Write-Host "Rollback successful. Previous application restored."
        }
        else {
            throw "Rollback container started but failed its health check."
        }
    }
    else {
        Write-Host "No previous image available. Removing failed deployment."
    }

    throw "Deployment failed. Rollback procedure completed. Original error: $DeploymentError"
}
