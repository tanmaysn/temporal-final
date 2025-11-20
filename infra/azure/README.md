# Azure Infrastructure

This directory contains Terraform configuration for provisioning Azure infrastructure resources.

## Overview

This Terraform configuration creates the following Azure resources:

- **Resource Group**: Container for all resources
- **Azure Kubernetes Service (AKS)**: Managed Kubernetes cluster for containerized workloads
- **Azure Container Registry (ACR) Integration**: Role assignment to allow AKS to pull images from ACR
- **Storage Account**: Blob storage for Airflow logs with automatic lifecycle management

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) installed (version 1.0+)
- Azure CLI installed and configured
- Appropriate Azure subscription and permissions
- Azure service principal or user account with permissions to create resources

## Required Variables

The following variables must be set in `terraform.tfvars`:

| Variable | Description | Required |
|----------|-------------|----------|
| `tenant_id` | Azure tenant ID | Yes |
| `subscription_id` | Azure subscription ID | Yes |
| `rg_name` | Name prefix for the resource group | Yes |
| `app_name` | Application name (used in resource naming) | Yes |
| `location` | Azure region for resources | Yes |
| `default_node_pool_vm_size` | VM size for AKS node pool | No (default: `Standard_D4s_v3`) |
| `acr_name` | Name of existing Azure Container Registry | No (default: `tanmaysn`) |
| `acr_resource_group_name` | Resource group name for ACR | No (default: `tanmaysn-rg`) |

## Usage

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Review the Plan

```bash
terraform plan
```

### 3. Apply the Configuration

```bash
terraform apply
```

### 4. Destroy Resources

```bash
terraform destroy
```

## Resources Created

### Resource Group
- Name: `{rg_name}-rg`

### Azure Kubernetes Service (AKS)
- Name: `{rg_name}-{app_name}-aks`
- DNS Prefix: `{app_name}-aks`
- Identity: System-assigned managed identity
- Storage Profile: Blob driver enabled
- Default Node Pool: 1 node with configurable VM size

### Storage Account
- Name: `{app_name}airflowsa`
- Type: Standard LRS
- Container: `airflow-logs` (private access)
- Lifecycle Policy: Automatically deletes logs older than 7 days

### Role Assignment
- Grants ACR pull permissions to the AKS cluster's kubelet identity

## Notes

- The ACR must exist before running this Terraform configuration
- The storage account lifecycle policy automatically prunes Airflow logs after 7 days
- Ensure you have appropriate permissions to create AKS clusters and assign roles

