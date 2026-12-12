#!/bin/bash

SERVICE="apache2"

echo "=========================================="
echo "         APACHE SERVICE MONITOR           "
echo "=========================================="
echo "Checking $SERVICE status..."

if systemctl is-active --quiet $SERVICE; then
    echo "[OK] $SERVICE is currently running smoothly."
else
    echo "[WARNING] $SERVICE is stopped! Attempting to restart..."
    sudo systemctl start $SERVICE

    if systemctl is-active --quiet $SERVICE; then
        echo "[SUCCESS] $SERVICE has been restarted and is now running!"
    else
        echo "[ERROR] Failed to restart $SERVICE. Please check system logs."
    fi
fi

echo "=========================================="
#!/bin/bash

SERVICE="apache2"

echo "=========================================="
echo "         APACHE SERVICE MONITOR           "
echo "=========================================="
echo "Checking $SERVICE status..."

if systemctl is-active --quiet $SERVICE; then
    echo "[OK] $SERVICE is currently running smoothly."
else
    echo "[WARNING] $SERVICE is stopped! Attempting to restart..."
    sudo systemctl start $SERVICE

    if systemctl is-active --quiet $SERVICE; then
        echo "[SUCCESS] $SERVICE has been restarted and is now running!"
    else
        echo "[ERROR] Failed to restart $SERVICE. Please check system logs."
    fi
fi

echo "=========================================="
