# AWS Cloud CI/CD Pipeline Automation

## Project Overview

This project demonstrates an automated CI/CD pipeline using Jenkins, GitHub, Docker, Python, Flask, and Pytest.

The pipeline retrieves application source code from GitHub, installs dependencies, executes automated tests, publishes JUnit test reports, builds uniquely tagged Docker images, and deploys the application.

It also implements automated deployment health checks and rollback functionality. If a new deployment fails, the script restores the previously working Docker image.

The project currently runs locally on Windows using Jenkins and Docker Desktop. AWS cloud deployment is a planned future enhancement.

## Architecture

```text
          Developer
              |
              v
       GitHub Repository
              |
              v
           Jenkins
              |
              v
       Source Code Checkout
              |
              v
     Install Dependencies
              |
              v
       Run Pytest Tests
              |
              v
      Publish JUnit Report
              |
              v
      Build Docker Image
              |
              v
     Unique Image Tag
              |
              v
     Deployment Script
              |
              v
       Health Check
              |
        +-----+-----+
        |           |
      Success     Failure
        |           |
        v           v
   Deployment    Rollback to
    Complete    Previous Image
                    |
                    v
              Health Check
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Git and GitHub | Source code management |
| Jenkins | CI/CD pipeline automation |
| Docker | Application containerization |
| Python | Application development |
| Flask | Web application framework |
| Pytest | Automated testing |
| JUnit | Test result reporting |
| PowerShell | Deployment automation and scripting |
| AWS | Planned future cloud deployment |

## Project Structure

```text
AWS-Cloud-CI-CD-Pipeline-Automation/
|
+-- app/
|   +-- app.py
|   +-- requirements.txt
|
+-- docker/
|   +-- Dockerfile
|
+-- jenkins/
|   +-- Jenkinsfile
|
+-- scripts/
|   +-- deploy-with-rollback.ps1
|
+-- tests/
|   +-- test_app.py
|
+-- .dockerignore
+-- .gitignore
+-- requirements-dev.txt
+-- README.md
```

## CI/CD Pipeline Stages

### 1. Source Code Checkout

Jenkins retrieves application source code from the configured GitHub repository.

The Jenkins job uses GitHub credentials to access the private repository and checks for changes through SCM polling.

### 2. Dependency Installation

Docker runs a Python 3.13 environment and installs the application and development dependencies from `requirements-dev.txt`.

### 3. Automated Testing

Pytest executes automated tests to validate the Flask application.

The current test suite contains two automated tests.

### 4. JUnit Test Reporting

Jenkins publishes test results using the JUnit plugin.

Test results are available in the Jenkins build's Test Result section.

### 5. Docker Image Build

Jenkins builds the application image using:

```powershell
docker build -t aws-cloud-cicd:build-8 -f docker/Dockerfile .
```

Each Jenkins build uses a unique image tag based on its build number.

Example:

```text
aws-cloud-cicd:build-7
aws-cloud-cicd:build-8
```

### 6. Automated Deployment

The deployment script:

- Identifies the previously deployed image.
- Removes the existing application container.
- Starts the new Docker container.
- Maps host port `5001` to container port `5000`.
- Checks application health.

Script location:

```text
scripts/deploy-with-rollback.ps1
```

### 7. Automated Rollback

If the new container cannot start or fails its health check:

- The failed container is removed.
- The previous Docker image is identified.
- The previous application version is restarted.
- A health check verifies the restored application.

A failed deployment is reported as a failed release even when rollback successfully restores the previous application.

## Application Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application information |
| `/health` | Application health status |

The Flask application listens on port `5000` inside the container.

The local application is accessible through:

```text
http://localhost:5001
```

## Run the Application Locally

### Build Docker Image

```powershell
docker build -t aws-cloud-cicd:v1 -f docker/Dockerfile .
```

### Start Docker Container

```powershell
docker run -d --name aws-cicd-verify -p 5001:5000 aws-cloud-cicd:v1
```

### Test Application

```powershell
Invoke-RestMethod http://localhost:5001/
Invoke-RestMethod http://localhost:5001/health
```

### Stop and Remove Container

```powershell
docker stop aws-cicd-verify
docker rm aws-cicd-verify
```

## Jenkins Pipeline Configuration

- Jenkins runs as a Windows service.
- The Jenkins job uses Pipeline Script from SCM.
- GitHub private repository access is configured through Jenkins credentials.
- Jenkinsfile location: `jenkins/Jenkinsfile`.
- Docker provides a consistent Python testing environment.
- SCM polling checks the repository for changes.
- The deployment stage executes the PowerShell rollback script.

## Rollback Testing

Rollback functionality was tested by intentionally attempting to deploy a nonexistent Docker image:

```text
aws-cloud-cicd:rollback-test-does-not-exist
```

Expected behavior:

1. Docker fails to start the nonexistent image.
2. The deployment script detects the failure.
3. The previously deployed image is restored.
4. The health check confirms successful recovery.

Verified test output:

```text
Previous image: aws-cloud-cicd:build-8
Deployment failed: Failed to start the new container.
Rolling back to previous image: aws-cloud-cicd:build-8
Rollback successful. Previous application restored.
```

The restored container was independently verified:

```text
Image: aws-cloud-cicd:build-8 | Status: running

status
------
healthy
```

## Current Project Status

- [x] Flask application developed.
- [x] GitHub repository configured.
- [x] Jenkins installed and configured.
- [x] GitHub repository connected to Jenkins.
- [x] SCM polling configured.
- [x] Python dependencies installed through Docker.
- [x] Automated Pytest execution.
- [x] JUnit test report publishing.
- [x] Docker image build.
- [x] Unique Docker image tags.
- [x] Automated application deployment.
- [x] Application health checks.
- [x] Deployment rollback implementation.
- [x] Failed deployment simulation.
- [x] Successful rollback verification.
- [x] GitHub repository synchronized.

## Future Enhancements

- [ ] Configure GitHub webhooks for event-driven builds.
- [ ] Push Docker images to Docker Hub or Amazon ECR.
- [ ] Provision AWS infrastructure using Terraform.
- [ ] Deploy the application on AWS.
- [ ] Implement cloud monitoring and centralized logging.
- [ ] Add deployment notifications.

## Repository

GitHub: https://github.com/vijay4-collab/AWS-Cloud-CI-CD-Pipeline-Automation

## Author

Vijay R

B.E. Computer Science and Engineering

**Project Focus:** Cloud Computing | DevOps | CI/CD Automation | Docker | Jenkins