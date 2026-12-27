#!/bin/bash

echo "================================"
echo "      WEBSITE HEALTH CHECK"
echo "================================"

echo "Time: $(date)"
echo "Server: $(hostname)"

# Check Nginx service
SERVICE=$(systemctl is-active nginx 2>/dev/null)

# Check website with a 5-second timeout
HTTP_STATUS=$(curl -sS --max-time 5 \
-o /dev/null \
-w "%{http_code}" \
http://localhost/project.html 2>/dev/null)

echo "Nginx Status: $SERVICE"
echo "Website HTTP Status: $HTTP_STATUS"

# Decide whether website is healthy
if [ "$SERVICE" = "active" ] && [ "$HTTP_STATUS" = "200" ]; then
    echo "RESULT: WEBSITE HEALTHY"
    echo "================================"
    exit 0
else
    echo "RESULT: WEBSITE PROBLEM DETECTED"
    echo "================================"
    exit 1
fi
