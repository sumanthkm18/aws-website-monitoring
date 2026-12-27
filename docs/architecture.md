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
