# 🚀 AWS MLOps Platform using Terraform (Automated ML Training)

This project implements a foundational MLOps platform on AWS using Terraform. It provisions cloud infrastructure and automates a machine learning training workflow end-to-end using Infrastructure as Code and instance bootstrap automation.

The project demonstrates how real-world teams create reproducible ML infrastructure, secure compute environments, and automated training workers.

---

## 📌 Project Overview

This solution uses Terraform to provision AWS resources required for a basic MLOps training pipeline. A compute instance is automatically configured at launch to download a dataset, train a machine learning model, and store the trained model artifact back in cloud storage.

The entire setup is reproducible, version-controlled, and security-aligned with cloud best practices.

---

## 🧱 Infrastructure Provisioned

Using Terraform, the following resources are created:

- Amazon S3 bucket for ML datasets and model artifacts
- EC2 instance for ML training workloads
- Security Group for controlled network access
- IAM Role attached to EC2 for secure S3 access (no static credentials)
- IAM Instance Profile and role policy attachment
- Dynamic AMI lookup via Terraform data source
- Terraform outputs for automation reference

---

## ⚙️ Automated MLOps Training Workflow

The implemented workflow follows a practical MLOps pattern:

1. Training dataset stored in S3
2. EC2 training node provisioned with Terraform
3. IAM role provides secure S3 permissions
4. Bootstrap script runs automatically at instance startup
5. Python and ML dependencies installed
6. Dataset downloaded from S3
7. Model trained using scikit-learn
8. Model artifact (`model.joblib`) generated
9. Model artifact uploaded back to S3

No manual configuration is required after infrastructure provisioning.

---

## 🤖 Instance Bootstrap Automation

An EC2 user_data bootstrap script is used to automate environment setup and training execution. On launch, the instance automatically:

- Updates system packages
- Installs Python runtime
- Installs ML libraries (pandas, scikit-learn, joblib)
- Installs AWS CLI
- Downloads dataset from S3
- Executes training script
- Uploads model artifact to S3

This reflects the immutable ML worker pattern used in production MLOps platforms.

---

## 🐳 Containerization

The ML training application is containerized using Docker:

- Dockerfile created for ML training app
- Dependencies defined via requirements.txt
- Docker image built locally
- Training executed inside container

This enables portable and reproducible ML runtime environments and prepares the workload for Kubernetes deployment.

---

## 📂 Project Structure

mlops-terraform-aws/
- main.tf
- bootstrap.sh
- dataset.csv
- .gitignore
- .terraform.lock.hcl
- ml-app/
  - train.py
  - requirements.txt
  - Dockerfile

---

## 🔐 Security Best Practices

- IAM Role used instead of access keys
- No credentials stored on compute instance
- Terraform state files excluded from Git
- PEM key files excluded via .gitignore
- Principle of secure instance access followed

---

## 🛠️ Technology Stack

Terraform  
AWS EC2  
AWS S3  
AWS IAM  
Docker  
Python  
Scikit-learn  
Git & GitHub

---

## 🎯 Learning Outcomes

- Infrastructure as Code for ML platforms
- Secure cloud access using IAM roles
- Automated ML training infrastructure
- Bootstrap provisioning pattern
- Reproducible ML environments
- Cloud artifact storage design
- Containerized ML workloads

---

## 👩‍💻 Author
Nandini Ellapu  
