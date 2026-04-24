#  Scalable Web Application using AWS NLB & Auto Scaling

##  Project Overview

This project demonstrates the deployment of a highly scalable and low-latency web application using AWS cloud services. It uses a Network Load Balancer (NLB) to efficiently distribute traffic across multiple EC2 instances managed by an Auto Scaling Group.

---

##  Objectives

* Build a high-performance web application architecture
* Ensure high availability using multi-AZ deployment
* Automatically scale infrastructure based on demand
* Implement health checks for fault tolerance

---

##  AWS Services Used

* Amazon EC2
* Network Load Balancer (NLB)
* Auto Scaling Group
* Target Groups
* VPC & Subnets

---

##  Architecture

# Architecture Diagram (Simplified)

User
  │
  ▼
NLB (Port 80)
  │
  ▼
Target Group
  │
  ├── EC2 Instance (AZ-a)
  └── EC2 Instance (AZ-b)
         ↑
     Auto Scaling Group

* Flow:
Internet → NLB → Target Group → Auto Scaling Group → EC2 Instances (Multi-AZ)

* Architecture Flow

User → Network Load Balancer → Target Group → EC2 Instances (Auto Scaling)

* Components:

- **Network Load Balancer (NLB)**
  - Handles incoming traffic
  - Distributes requests across instances

- **Target Group**
  - Monitors health of EC2 instances
  - Routes traffic only to healthy instances

- **Auto Scaling Group**
  - Maintains desired number of EC2 instances
  - Automatically replaces unhealthy instances

- **EC2 Instances**
  - Run a simple web application using user-data script
  - Serve HTTP traffic on port 80

---

## ⚙️ Implementation Steps

###  Launch Template

* Created EC2 launch template with:

  * Amazon Linux AMI
  * Instance type: t3.micro
  * User data script to install Apache

###  Auto Scaling Group

* Minimum: 2
* Desired: 2
* Maximum: 2
* Distributed across 2 Availability Zones

###  Target Group

* Protocol: TCP
* Port: 80
* Health check: HTTP
* Success codes: 200–299

###  Network Load Balancer

* Type: Internet-facing
* Listener: TCP:80
* Forwarding to target group

##  Testing & Output

Application successfully accessed using NLB DNS:

✔ Load balanced traffic across multiple EC2 instances
✔ Verified instance-level responses
✔ Health checks ensured only active instances received traffic

---

##  Screenshots

### 🔹 Launch Template
<img src="screenshots/1-launch-template.png" width="700"/>

Shows configuration of EC2 launch template including AMI, instance type, and user data script.

### 🔹 EC2 Instances
<img src="screenshots/2-ec2-instances.png" width="700"/>

Displays running EC2 instances across multiple Availability Zones with healthy status checks.

### 🔹 Target Group
<img src="screenshots/3-target-group.png" width="700"/>

Indicates registered targets and their health status used by the load balancer.

### 🔹 Network Load Balancer
<img src="screenshots/4-load-balancer.png" width="700"/>

Shows NLB configuration including listeners and routing to target group.

### 🔹 Auto Scaling Group
<img src="screenshots/5-auto-scaling-group.png" width="700"/>

Demonstrates desired capacity and automatic instance management.

### 🔹 Final Output
<img src="screenshots/6-working-output.png" width="700"/>

Shows successful application access via NLB DNS endpoint.

---

##  Challenges Faced

* SSH connection timeout due to missing public IP
* Instances unhealthy due to missing Apache installation
* DNS_PROBE_FINISHED_NXDOMAIN due to DNS propagation delay
* NLB timeout caused by incorrect security group configuration

---

##  Solutions Implemented

* Enabled auto-assign public IP in subnet
* Fixed user data script for Apache installation
* Waited for DNS propagation
* Recreated NLB with correct configuration

---

##  Key Learnings

* Difference between Application Load Balancer and Network Load Balancer
* Importance of subnet and networking configuration
* Debugging real-world AWS deployment issues
* Understanding health checks and traffic routing

---

##  Future Improvements

* Add HTTPS support using SSL/TLS
* Integrate Route 53 for custom domain
* Automate infrastructure using Boto3

---

##  Author

Mrunali Patil
