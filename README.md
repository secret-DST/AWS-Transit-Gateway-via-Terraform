# AWS-Transit-Gateway-via-Terraform

## Architecture 
<img width="881" height="632" alt="Transit GW" src="https://github.com/user-attachments/assets/1b5e6a1d-c3ef-41b3-9a1c-5c377f340d1b" />

# AWS Transit Gateway Architecture with Terraform

## Overview

This project demonstrates how to build a multi-VPC network architecture on AWS using **Terraform** and **AWS Transit Gateway (TGW)**.

The infrastructure consists of three separate Amazon Virtual Private Clouds (VPCs), each hosting an EC2 instance. An AWS Transit Gateway connects all three VPCs, allowing resources to communicate privately using their private IP addresses without requiring individual VPC peering connections.

The infrastructure is provisioned and managed as Infrastructure as Code (IaC) using Terraform.

## Architecture

The project deploys the following architecture:

- **3 AWS VPCs** – Independent virtual networks.
- **3 Public Subnets** – One subnet in each VPC.
- **3 Internet Gateways (IGWs)** – Provide internet connectivity.
- **3 EC2 Instances** – One Ubuntu EC2 instance per VPC.
- **1 AWS Transit Gateway** – Central hub connecting all three VPCs.
- **3 Transit Gateway VPC Attachments** – Connect each VPC to the Transit Gateway.
- **Route Tables** – Direct inter-VPC traffic through the Transit Gateway.
- **Security Groups** – Control inbound and outbound instance traffic.

### Network Diagram

```mermaid
flowchart TB
    TGW["AWS Transit Gateway"]

    TGW --- A1["VPC 1 Attachment"]
    TGW --- A2["VPC 2 Attachment"]
    TGW --- A3["VPC 3 Attachment"]

    A1 --- VPC1["VPC 1"]
    A2 --- VPC2["VPC 2"]
    A3 --- VPC3["VPC 3"]

    VPC1 --- EC2A["EC2 Instance 1"]
    VPC2 --- EC2B["EC2 Instance 2"]
    VPC3 --- EC2C["EC2 Instance 3"]

    IGW1["Internet Gateway 1"] --- VPC1
    IGW2["Internet Gateway 2"] --- VPC2
    IGW3["Internet Gateway 3"] --- VPC3
```

### Network Communication

The Transit Gateway enables private communication between the three VPCs.

| Source | Destination | Traffic Path |
|---|---|---|
| EC2 1 | EC2 2 | VPC 1 → TGW → VPC 2 |
| EC2 1 | EC2 3 | VPC 1 → TGW → VPC 3 |
| EC2 2 | EC2 1 | VPC 2 → TGW → VPC 1 |
| EC2 2 | EC2 3 | VPC 2 → TGW → VPC 3 |
| EC2 3 | EC2 1 | VPC 3 → TGW → VPC 1 |
| EC2 3 | EC2 2 | VPC 3 → TGW → VPC 2 |

## Technologies Used

- Amazon Web Services (AWS)
- AWS VPC
- AWS Transit Gateway
- AWS EC2
- AWS Internet Gateway
- AWS Route Tables
- AWS Security Groups
- Terraform
- Ubuntu Linux

### File Descriptions

| File | Description |
|---|---|
| `backend.tf` | Configures the Terraform S3 remote backend. |
| `main.tf` | Creates the three VPCs, subnets, Internet Gateways, route tables and EC2 instances. |
| `outputs.tf` | Displays the public IP addresses of the EC2 instances. |
| `provider.tf` | Configures the Terraform AWS provider and AWS region. |
| `securitygroups.tf` | Defines security groups for the EC2 instances. |
| `transitgw.tf` | Creates the Transit Gateway, VPC attachments and inter-VPC routes. |
| `user_data.sh` | Executes the EC2 instance bootstrap script. |
| `variable.tf` | Declares the Terraform input variables. |

### Configure the Terraform backend

The project includes an S3 backend configuration in `backend.tf`.
Since we are working with AWS, we will leverage S3 to store our terraform state file. This is because storing our terraform state file remotely is much more secure than keeping it locally. Human error, accidental deletion are also risks associated with storing it locally. In addition, storing it remotely will enable seamless collaboration as any other entity working on the same terraform project can access it - with the right controls and access.

Previously, DynamoDB was utilised alongside S3 to provide state locking, to prevent concurrent operations, which could result in corrupting the state file. However, terraform has made this process more convenient by providing state locking through "use_lockfile = true" configuration. Therefore, we will only be utilising S3 with the built in configuration, rather than the deprecated DynamoDB method. (The configuration for this process is in backend.tf)
Before deployment, update the following placeholders with your own existing S3 bucket and state-file key:

```hcl
terraform {
  backend "s3" {
    bucket       = "YOUR-S3-BUCKET-NAME"
    region       = "eu-west-2"
    key          = "terraform/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}
```

Alternatively, you can temporarily disable the S3 backend configuration if you want to use local Terraform state.

### User data script
The bash script in "user_data.sh" is a simple but fault-proof configuration for the ec2 instances we deploy in across the subnets. It creates a simple Apache 2 web server, that displays the hostname of each EC2 instance.

### Configure Terraform variables

Create a `terraform.tfvars` file in the project directory.

Populate it with your AWS network and EC2 configuration:

```hcl
vpc_cidrs = [
  "10.0.0.0/16",
  "10.1.0.0/16",
  "10.2.0.0/16"
]

subnet_cidrs = [
  "10.0.1.0/24",
  "10.1.1.0/24",
  "10.2.1.0/24"
]

subnet_azs = [
  "eu-west-2a",
  "eu-west-2b",
  "eu-west-2c"
]

all_traffic  = "0.0.0.0/0"
ami          = "YOUR-UBUNTU-AMI-ID"
instance_type = "t2.micro"
key_name      = "YOUR-EC2-KEY-PAIR"
```

**Important:** The example CIDR blocks are illustrative. Ensure your VPC CIDRs do not overlap and that your chosen Availability Zones are available in your AWS region.

The default AWS region configured in `provider.tf` is `eu-west-2` (London).



## Transit Gateway Configuration

The Transit Gateway is configured with the following settings:

| Configuration | Value |
|---|---|
| Amazon Side ASN | 64512 |
| DNS Support | Enabled |
| VPN ECMP Support | Enabled |
| Default Route Table Association | Enabled |
| Default Route Table Propagation | Enabled |
| Shared Attachment Acceptance | Enabled |

The ASN (64512) identifies the Transit Gateway's autonomous system number. It is particularly relevant when integrating with external networks through BGP, VPN or Direct Connect.

For this project, no manual BGP configuration is required for communication between the three VPCs.

## Routing Configuration

Each VPC has its own route table containing:

- A default route (`0.0.0.0/0`) pointing to its Internet Gateway.
- Routes to the other two VPC CIDR blocks pointing to the Transit Gateway.

This allows each VPC to maintain internet connectivity while also communicating privately with the other VPCs.

The Transit Gateway uses its default route table, with attachment association and propagation enabled.

## Testing Connectivity

After deployment, Terraform will display the public IP addresses of the three EC2 instances.

You can retrieve the outputs again using:

```bash
terraform output
```

### 1. Connect to an EC2 instance

Use SSH to connect to EC2 Instance 1:

```bash
ssh -i YOUR-KEY.pem ubuntu@EC2-1-PUBLIC-IP
```

### 2. Test private connectivity

From EC2 Instance 1, curl EC2 Instance 2 and 3 using its private IP address. If the command returns the sturucture of the webpage,
you have successfully set up the transit gateway architecture. In addition, you may curl the private IP from other instances,
ie: EC2 2 and EC2 3.

## Important Considerations

- VPC CIDR blocks must not overlap.
- Transit Gateway attachments require appropriate subnets in each VPC.
- Each VPC route table must contain routes to the other VPC CIDR blocks through the Transit Gateway.
- Security groups must allow the required inter-VPC traffic.
- The project currently uses public subnets and public IP addresses for EC2 instances.
- The S3 backend bucket must exist before Terraform initialization.
- AWS Transit Gateway, VPC attachments and EC2 instances incur AWS charges. Review pricing before deploying.

For production environments, consider using dedicated Transit Gateway attachment subnets across multiple Availability Zones, private EC2 subnets, and more restrictive security group rules.

## Cleanup

To avoid unnecessary AWS charges, destroy the infrastructure when you have finished testing run:
terraform destroy. 

**Note:** Terraform will remove the infrastructure it manages. The S3 backend bucket and other pre-existing resources are not automatically deleted.

## Learning Objectives

This project demonstrates practical experience with:

- Building AWS network infrastructure using Terraform.
- Creating and managing multiple VPCs.
- Implementing AWS Transit Gateway.
- Configuring VPC attachments.
- Managing routing between multiple VPCs.
- Understanding private communication between AWS networks.
- Deploying EC2 instances using Terraform.
- Using Infrastructure as Code to automate AWS deployments.
