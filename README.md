# AWS Website Deployment and Monitoring

## Project Overview
Deployed a static website on an Ubuntu EC2 instance
using Nginx and built a monitoring and alerting setup.

## AWS Services Used
- Amazon EC2
- Amazon CloudWatch
- Amazon SNS
- AWS Systems Manager

## Linux Tools
- Bash scripting
- Cron scheduling
- Nginx
- curl
- systemctl

## Monitoring Features
- Nginx service health check
- Website HTTP status check
- Automated checks every 5 minutes
- Local monitoring logs
- CloudWatch CPU utilization alarm
- SNS email notifications
- CloudWatch monitoring dashboard

## Alarm Configuration
- Metric: CPUUtilization
- Threshold: Greater than 80%
- Evaluation period: 5 minutes

## Testing
- Website returned HTTP 200.
- Nginx service was active.
- Monitoring script returned exit code 0 when healthy.
- Failure handling was tested using simulated values.
- SNS test email was successfully delivered.

## Future Improvements
- Publish custom website health metrics to CloudWatch.
- Add more monitoring and troubleshooting tests.
- Improve documentation and architecture diagrams.
## Screenshots

### EC2 Hosted Website
![EC2 Website](screenshots/ec2-website.png)

### CloudWatch Monitoring Dashboard
![CloudWatch Dashboard](screenshots/cloudwatch-dashboard.png)
