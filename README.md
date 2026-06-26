# 🚀 Terraform Azure Monitoring

A simple Terraform project to create Azure Monitoring resources for tracking logs, alerts, and resource health using simple terraform code.

## 📖 Project Overview

This project demonstrates how to provision Azure Monitoring resources using Terraform.

The infrastructure includes:

✅ Resource Group
✅ Log Analytics Workspace
✅ Azure Monitor Action Group
✅ Metric Alert

---

## 📂 Project Structure

```bash
terraform-azure-monitoring/
│── main.tf
│── outputs.tf
│── .gitignore
│── README.md
```

---

## ⚙️ Prerequisites

Before starting, make sure you have:

* Terraform installed
* Azure CLI installed
* Azure Subscription
* Azure login access

---

## 🔑 Login to Azure

```bash
az login
```

---

## 🚀 Terraform Commands

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Preview Changes

```bash
terraform plan
```

### Deploy Resources

```bash
terraform apply -auto-approve
```

---

## 📤 Outputs

After successful deployment, Terraform displays:

* Resource Group Name
* Workspace Name
* Action Group Name

---

## 🧹 Destroy Resources

To remove all created resources:

```bash
terraform destroy -auto-approve
```

---

## 🔒 Important Notes

⚠️ Never push these files to GitHub:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfvars
.terraform.lock.hcl
```

Reason:

* `.terraform/` contains provider binaries
* `.tfstate` may contain sensitive information
* Terraform downloads providers automatically

---

## 📸 Architecture Flow

```text
Terraform
    ↓
Resource Group
    ↓
Log Analytics Workspace
    ↓
Action Group
    ↓
Metric Alert
```

---

## 🎯 Learning Goals

This project helps understand:

* Infrastructure as Code (IaC)
* Azure Monitoring
* Alert Configuration
* Terraform Resource Management

---

## 👨‍💻 Author

**Ranjeet Kumar**

DevOps | Terraform | Azure | Kubernetes
