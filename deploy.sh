#!/bin/bash

# FCM Notification API - VPS Deployment Script
# Run this script on your Hostinger VPS

echo "🚀 FCM Notification API - Deployment Script"
echo "=============================================="

# Step 1: Clone repository
echo "📥 Step 1: Cloning repository..."
cd /root
git clone https://github.com/PraveenCoder2007/fcm.git fcm-notification-api
cd fcm-notification-api

# Step 2: Install dependencies
echo "📦 Step 2: Installing dependencies..."
npm install

# Step 3: Create Firebase credentials file
echo "🔑 Step 3: Creating Firebase credentials file..."
echo "⚠️  IMPORTANT: You need to paste your Firebase credentials!"
echo "Copy your firebase-credentials.json content and paste it when prompted."
echo ""
read -p "Press Enter when you're ready to create the credentials file..."

nano firebase-credentials.json

# Step 4: Setup systemd service
echo "⚙️  Step 4: Setting up systemd service..."
sudo cp fcm-notification.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable fcm-notification
sudo systemctl start fcm-notification

# Step 5: Open firewall port
echo "🔥 Step 5: Opening firewall port 3001..."
sudo ufw allow 3001/tcp

# Step 6: Check service status
echo "✅ Step 6: Checking service status..."
sudo systemctl status fcm-notification

echo ""
echo "=============================================="
echo "🎉 Deployment Complete!"
echo "=============================================="
echo ""
echo "Your FCM API is running at: http://$(curl -s ifconfig.me):3001"
echo ""
echo "Test it with:"
echo "curl http://localhost:3001/"
echo ""
echo "View logs:"
echo "sudo journalctl -u fcm-notification -f"
echo ""
