# AWS Cloud CI/CD Pipeline Automation



## Project Overview



This project demonstrates an automated Continuous Integration (CI) pipeline using Jenkins, GitHub, Docker, Python, Flask, and Pytest.



The pipeline automatically retrieves application source code from a GitHub repository, installs dependencies, executes automated tests, publishes JUnit test reports, and builds a Docker image.



The project is designed to demonstrate practical DevOps CI/CD skills and provide a foundation for future AWS cloud deployment.



## Architecture



```text

&#x20;      Developer

&#x20;          |

&#x20;          v

&#x20;     GitHub Repository

&#x20;          |

&#x20;          v

&#x20;        Jenkins

&#x20;          |

&#x20;          v

&#x20; Install Dependencies

&#x20;          |

&#x20;          v

&#x20;   Run Pytest Tests

&#x20;          |

&#x20;          v

&#x20;  Generate JUnit Report

&#x20;          |

&#x20;          v

&#x20;   Build Docker Image

&#x20;          |

&#x20;          v

&#x20;  Docker Container

&#x20;          |

&#x20;          v

&#x20;   Flask Application

```



## Technology Stack



| Technology | Purpose |

|---|---|

| AWS | Planned cloud deployment |

| Git \& GitHub | Source code management |

| Jenkins | CI/CD automation |

| Docker | Application containerization |

| Python | Application development |

| Flask | Web application framework |

| Pytest | Automated testing |

| JUnit | Test report publishing |

| PowerShell | Windows command-line operations |



## Project Structure



```text

AWS-Cloud-CI-CD-Pipeline-Automation/

│

├── app/

│   ├── app.py

│   └── requirements.txt

│

├── docker/

│   └── Dockerfile

│

├── jenkins/

│   └── Jenkinsfile

│

├── tests/

│   └── test\_app.py

│

├── .dockerignore

├── .gitignore

├── requirements-dev.txt

└── README.md

```



## CI Pipeline Stages



### 1. Source Code Checkout

Jenkins retrieves the application source code from the GitHub repository.



### 2. Dependency Installation

Docker runs a Python environment and installs the application and development dependencies.



### 3. Automated Testing

Pytest executes automated tests to validate the Flask application endpoints.



### 4. JUnit Test Reporting

Jenkins publishes test results in its Test Result section using the JUnit plugin.



### 5. Docker Image Build

Jenkins builds a Docker image using the Dockerfile.



**Docker image:** `aws-cloud-cicd:v1`



## Application Endpoints



| Endpoint | Description |

|---|---|

| `/` | Application information |

| `/health` | Application health status |



The application runs on port `5000` inside the container.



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

```



```powershell

Invoke-RestMethod http://localhost:5001/health

```



### Stop and Remove Container



```powershell

docker stop aws-cicd-verify

docker rm aws-cicd-verify

```



## Jenkins Pipeline Configuration



\- Jenkins runs as a Windows service.

\- Pipeline is configured using Pipeline Script from SCM.

\- GitHub private repository access is configured through Jenkins credentials.

\- Jenkinsfile location: `jenkins/Jenkinsfile`.

\- Docker is used to provide a consistent Python testing environment.



## Current Project Status



\- \[x] Flask application developed.

\- \[x] GitHub repository configured.

\- \[x] Jenkins installed and configured.

\- \[x] GitHub repository connected to Jenkins.

\- \[x] Python dependencies installed through Docker.

\- \[x] Automated Pytest execution.

\- \[x] JUnit test report publishing.

\- \[x] Docker image successfully built.

\- \[x] Docker container successfully started.

\- \[x] Application endpoints validated.



## Future Enhancements



\- \[ ] Configure GitHub webhook for automatic builds.

\- \[ ] Push Docker images to Docker Hub or Amazon ECR.

\- \[ ] Provision AWS infrastructure using Terraform.

\- \[ ] Deploy the application on AWS.

\- \[ ] Implement automated deployment.

\- \[ ] Add monitoring and logging.



## Repository



GitHub: https://github.com/vijay4-collab/AWS-Cloud-CI-CD-Pipeline-Automation



## Author



Vijay R



B.E. Computer Science and Engineering



**Project Focus:** Cloud Computing | DevOps | CI/CD Automation






SCM polling verification: Jenkins checks this repository for changes.
