# Automated Monitoring with Cron

## Purpose
Cron automatically executes the website health-check
script every five minutes on the EC2 server.

## Cron Schedule

```cron
*/5 * * * * /home/ssm-user/cloud-training/monitoring/website-check.sh >> /home/ssm-user/cloud-training/monitoring/website-check.log 2>&1

