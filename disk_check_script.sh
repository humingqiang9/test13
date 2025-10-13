#!/bin/bash

# Check disk usage
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}%!"
    # You can add more actions here, like sending an email
else
    echo "Disk usage is OK: ${usage}%"
fi