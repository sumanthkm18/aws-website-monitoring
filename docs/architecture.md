# AWS Project Architecture

## 1. EC2 Instance
- Runs Ubuntu Linux.
- Hosts the portfolio website using Nginx.
- Serves the website over HTTP on port 80.

## 2. Linux Monitoring
- Bash script checks Nginx service status.
- curl checks the website HTTP response.
- Cron executes the script every five minutes.
- Results are stored in a local log file.

## 3. Amazon CloudWatch
- Collects EC2 CPU utilization metrics.
- Monitors CPU usage through a dashboard.
- Alarm triggers when CPU utilization exceeds 80%.

## 4. Amazon SNS
- Receives notifications from the CloudWatch alarm.
- Sends email notifications to the confirmed subscription.

## Monitoring Flow

EC2 Website
    |
    v
Bash Health Check
    |
    v
Cron Scheduler
    |
    v
Local Monitoring Log

EC2 CPU Metrics
    |
    v
CloudWatch Alarm
    |
    v
SNS Topic
    |
    v
Email Notification
# AWS Website Deployment and Monitoring Architecture
```mermaid
flowchart TD
    A[User / Browser] -->|HTTP Port 80| B[EC2 Ubuntu Server]
    B --> C[Nginx Web Server]
    C --> D[Portfolio Website]

    E[Cron Scheduler] -->|Every 5 Minutes| F[Bash Health Check]
    F --> G[Check Nginx Status]
    F --> H[Check Website HTTP Status]
    G --> I[Monitoring Log]
    H --> I

    B -->|CPU Metrics| J[Amazon CloudWatch]
    J --> K{CPU Greater Than 80%?}
    K -->|Yes| L[Amazon SNS]
    L --> M[Email Notification]
    K -->|No| N[No Alert]
```
