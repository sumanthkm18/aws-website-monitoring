# AWS Website Deployment and Monitoring — Case Study

## 1. Project Objective

The objective of this project was to deploy a static portfolio website on an AWS EC2 instance and implement basic monitoring and alerting.

The project demonstrates practical knowledge of Linux administration, web hosting, Bash scripting, automation, and AWS monitoring services.

## 2. AWS Architecture

The project uses:

- **Amazon EC2:** Hosts the Ubuntu server.
- **Nginx:** Serves the portfolio website.
- **Amazon CloudWatch:** Monitors EC2 CPU utilization.
- **Amazon SNS:** Sends email notifications when the CPU alarm enters the alarm state.
- **AWS Systems Manager:** Provides server access through Session Manager.

A separate Linux monitoring workflow uses Bash and Cron to check website health.

See [Architecture Diagram](architecture.md).

## 3. Technologies Used

- Ubuntu Linux
- Nginx
- Bash scripting
- Cron
- Git and GitHub
- curl and systemctl
- Amazon EC2, CloudWatch, SNS and Systems Manager

## 4. Implementation

1. Launched an Ubuntu EC2 instance.
2. Configured access using AWS Systems Manager.
3. Installed and started Nginx.
4. Deployed a static portfolio website.
5. Created a Bash script to check Nginx status and website HTTP response.
6. Scheduled the health-check script every five minutes using Cron.
7. Stored monitoring output in a local log file.
8. Created a CloudWatch CPU utilization alarm and dashboard.
9. Configured SNS email notifications.

## 5. Monitoring and Alerting

The Bash health-check script verifies:

- Whether Nginx is active.
- Whether the website returns HTTP status 200.

The script returns exit code 0 when the website is healthy and exit code 1 when a problem is detected.

Cron runs the script every five minutes and appends its output to a log file.

CloudWatch separately monitors EC2 CPU utilization. An alarm is configured for CPU utilization greater than 80%, with SNS email notifications.

## 6. Testing and Results

The following tests were completed:

- Website returned HTTP 200.
- Nginx service was active.
- Health-check script returned exit code 0 for a healthy website.
- Failure-handling logic was tested using simulated values.
- Cron executions were verified through system logs.
- CloudWatch dashboard displayed CPU utilization and alarm status.
- SNS test email was successfully delivered.

Note: SNS email delivery was tested separately. An actual CPU-threshold alarm notification was not forced during testing.

## 7. Key Learning Outcomes

- Deploying and managing a Linux web server.
- Understanding EC2 and basic AWS infrastructure.
- Writing Bash scripts for operational checks.
- Automating recurring tasks using Cron.
- Checking HTTP responses with curl.
- Monitoring EC2 metrics with CloudWatch.
- Configuring SNS email notifications.
- Documenting and publishing projects using GitHub.

## 8. Future Improvements

- Publish custom website health metrics to CloudWatch.
- Configure CloudWatch alarms for additional operational metrics.
- Add HTTPS using a domain and SSL certificate.
- Improve website availability with a load balancer and Auto Scaling.
- Add more automated troubleshooting tests.
