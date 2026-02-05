#!/bin/bash
# Description: Interactive System Monitoring Tool with Logging

LOG_FILE="system_report_$(date +%F_%H-%M-%S).log"

while true; do
    clear
    echo "==============================="
    echo "  LINUX SYSTEM MONITOR v1.0    "
    echo "==============================="
    echo "1. View CPU Usage"
    echo "2. View Memory (RAM)"
    echo "3. View Disk Space"
    echo "4. View System Uptime"
    echo "5. Exit and Save Log"
    echo "-------------------------------"
    read -p "Select an option [1-5]: " choice

    case $choice in
        1)
            echo -e "\n[$(date)] Checking CPU..." | tee -a $LOG_FILE
            top -bn1 | grep "Cpu(s)" | awk '{print "Current Load: " $2 + $4 "%"}' | tee -a $LOG_FILE
            ;;
        2)
            echo -e "\n[$(date)] Checking RAM..." | tee -a $LOG_FILE
            free -h | awk '/Mem:/ {print "Total: " $2 " | Used: " $3 " | Free: " $4}' | tee -a $LOG_FILE
            ;;
        3)
            echo -e "\n[$(date)] Checking Disk..." | tee -a $LOG_FILE
            df -h / | grep -v Filesystem | tee -a $LOG_FILE
            ;;
        4)
            echo -e "\n[$(date)] Checking Uptime..." | tee -a $LOG_FILE
            uptime -p | tee -a $LOG_FILE
            ;;
        5)
            echo "Exiting. Final log saved to: $LOG_FILE"
            exit 0
            ;;
        *)
            echo "Invalid selection. Please try again."
            sleep 1
            ;;
    esac
    read -p "Press Enter to continue..."
done
