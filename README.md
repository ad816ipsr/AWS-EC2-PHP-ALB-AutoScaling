# 🚀 AWS EC2 PHP Application with Application Load Balancer & Auto Scaling

## 📌 Project Overview

This project demonstrates how to deploy a simple PHP web application on an AWS EC2 instance and configure a highly available, scalable infrastructure using an Application Load Balancer (ALB) and an Auto Scaling Group (ASG).

The Auto Scaling Group automatically launches new EC2 instances when CPU utilization exceeds the configured threshold, ensuring the application can handle increased traffic.

---

## 🎯 Objectives

- Host a simple PHP web application on an AWS EC2 instance.
- Configure an Application Load Balancer (ALB).
- Create an Auto Scaling Group using a Launch Template.
- Attach the ALB to the Auto Scaling Group.
- Configure Target Tracking Scaling Policy.
- Verify automatic scaling by generating CPU load.

---

## 🛠 AWS Services Used

- Amazon EC2
- Application Load Balancer (ALB)
- Target Group
- Launch Template
- Auto Scaling Group
- Amazon CloudWatch
- Security Groups

---

## 💻 Technologies Used

- Ubuntu Server 26.04 LTS
- Apache2
- PHP
- Bash Shell Script
- Git
- GitHub

---

## 📂 Project Files

| File | Description |
|------|-------------|
| `index.php` | Simple PHP web application displaying server IP and hostname |
| `userdata.sh` | User Data script used in the Launch Template to automatically configure new EC2 instances |
| `README.md` | Project documentation |

---

## ⚙️ Project Workflow

### Step 1
Launch an Ubuntu EC2 instance.

### Step 2
Install Apache and PHP.

### Step 3
Deploy a simple PHP application.

### Step 4
Create an Application Load Balancer.

### Step 5
Create a Target Group and register the EC2 instance.

### Step 6
Verify that the Target Group reports the instance as **Healthy**.

### Step 7
Create a Launch Template with a User Data script to automatically install Apache and PHP on new instances.

### Step 8
Create an Auto Scaling Group using the Launch Template.

Configuration:

- Desired Capacity: **1**
- Minimum Capacity: **1**
- Maximum Capacity: **3**

### Step 9
Attach the Auto Scaling Group to the existing Application Load Balancer Target Group.

### Step 10
Create a Target Tracking Scaling Policy.

Configuration:

- Metric: Average CPU Utilization
- Target Value: 50%

---

## 🧪 Testing Auto Scaling

CPU load was generated using the following command:

```bash
stress --cpu 2 --timeout 300
```

and

```bash
stress --cpu 2 --timeout 600
```

After CPU utilization exceeded the configured threshold:

- A new EC2 instance was automatically launched.
- The new instance executed the User Data script.
- Apache and PHP were installed automatically.
- The instance was registered with the Target Group.
- The Application Load Balancer began routing traffic to the new instance.

This confirmed that the Auto Scaling policy was working successfully.

---

## 📈 Project Outcome

Successfully deployed a scalable PHP web application using AWS services.

Achievements:

- Successfully hosted a PHP application on EC2.
- Configured an Application Load Balancer.
- Created a Launch Template with User Data.
- Configured an Auto Scaling Group.
- Implemented Target Tracking Scaling Policy.
- Verified automatic instance creation under CPU load.

---

## 📚 Skills Learned

- AWS EC2
- Application Load Balancer
- Target Groups
- Launch Templates
- Auto Scaling Groups
- CloudWatch Metrics
- Apache Web Server
- PHP Deployment
- Linux Administration
- Git
- GitHub

---

## 👨‍💻 Author

**Adarsh Prasad**

GitHub: https://github.com/ad816ipsr
