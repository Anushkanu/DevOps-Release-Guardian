# DevOps Release Guardian – Automated CI/CD Pipeline

## Project Overview

DevOps Release Guardian is a beginner-friendly DevOps project that automates application release validation, testing, Docker image building, and security scanning.

The project uses a Bash script to collect and validate application release information. GitHub Actions automates the CI/CD workflow, Docker packages the application, and Trivy scans the Docker image for known vulnerabilities.

## Features

- Interactive Bash-based release management.
- Developer name and application name validation.
- Application version validation.
- Development, Testing, and Production environment selection.
- Release ID generation and logging.
- Automated Bash syntax checking.
- Automated application tests.
- Docker image building.
- Container image vulnerability scanning using Trivy.
- GitHub Actions automation.

## Technologies Used

- Bash Scripting
- Git and GitHub
- GitHub Actions
- Docker
- Nginx
- Alpine Linux
- Trivy
- YAML
- HTML

## Project Structure

```text
DevOps-Release-Guardian/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── app/
│   └── index.html
│
├── tests/
│   └── test_release.sh
│
├── guardian.sh
├── Dockerfile
├── .gitignore
└── README.md
```

## CI/CD Workflow

The GitHub Actions pipeline runs automatically when code is pushed to the main branch.

1. Checkout the repository.
2. Validate Bash script syntax.
3. Execute automated tests.
4. Build the Docker image.
5. Scan the Docker image using Trivy.
6. Display security scan results.

## Docker Implementation

The application is packaged using Docker with Nginx as the base image.

Build the Docker image:

```bash
docker build -t release-guardian:v3 .
```

Run the container:

```bash
docker run -d -p 8080:80 --name release-guardian-app release-guardian:v3
```

Open the application:

`http://localhost:8080`

## Security Scanning with Trivy

Trivy is used to identify known vulnerabilities in the Docker image.

The project includes package updates through Alpine's package manager:

```dockerfile

```
