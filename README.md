# devsecops-trainee-task-Ranas-Security

## Contents
- log_checker.sh - Bash script to summarize log files.
- example.log - sample log file.
- env_info.py - Python script to print user, cwd, APP_ENV.
- Dockerfile - builds a container that runs env_info.py as non-root user.
- SECURITY_NOTES.md - DevSecOps reasoning.
- .github/workflows/ci.yml - optional CI workflow.

## Requirements
- Linux (or WSL/VM)
- Git
- Docker (for Task 2)
- Python 3.8+

## Task 1 - Run log checker
```bash
chmod +x ./log_checker.sh
./log_checker.sh example.log
#Task 2 - Build and run container
docker build -t devsecops-envinfo:latest .
docker run --rm -e APP_ENV=production devsecops-envinfo:latest

