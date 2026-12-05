#!/bin/bash

# Author: Nikhil Pathak

echo "================================="
echo "Name: Nikhil Pathak"
echo "Date: $(date)"
echo "================================="

echo ""
echo "System Information"

systeminfo | findstr "OS Name"

echo ""
echo "Memory Information"

systeminfo | findstr "Total Physical Memory"

echo ""
echo "Top Processes"

ps | head -3

echo ""
echo "Report generated successfully."