# 🚀 FCM Notification API - Hostinger VPS Deployment

## Server Details
- **VPS IP**: 72.62.196.30
- **Domain**: Configure your own domain or use IP:PORT
- **User**: root
- **Server**: srv1253199
- **Port**: 3001

## Deployment Steps

### 1. Connect to VPS
```bash
ssh root@72.62.196.30
```

### 2. Navigate to Application Directory
```bash
cd /root
mkdir -p fcm-notification-api
cd fcm-notification-api
```

### 3. Clone/Upload Project Files
If using Git:
```bash
git clone <your-repo-url> .
```

Or manually upload files via SCP from local machine:
```bash
scp -r d:\fcm-notification-api\fcm-notification-api\* root@72.62.196.30:/root/fcm-notification-api/
```

### 4. Install Dependencies
```bash
npm install
```

### 5. Test the Server
```bash
# Test with legacy server
npm start

# Or test with v1 server
node fcm-v1-server.cjs
```

### 6. Create Systemd Service
```bash
sudo nano /etc/systemd/system/fcm-notification.service
```

Paste the service configuration (see fcm-notification.service file)

### 7. Enable and Start Service
```bash
sudo systemctl daemon-reload
sudo systemctl enable fcm-notification
sudo systemctl start fcm-notification
sudo systemctl status fcm-notification
```

### 8. Configure Nginx Reverse Proxy
```bash
sudo nano /etc/nginx/sites-available/fcm-notification
```

Paste the Nginx configuration (see nginx-fcm.conf file)

### 9. Enable Nginx Site
```bash
sudo ln -s /etc/nginx/sites-available/fcm-notification /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

### 10. Open Firewall Port (if needed)
```bash
# Allow port 3001 through firewall
sudo ufw allow 3001/tcp
sudo ufw status
```

### 11. Test the API
```bash
# Test from VPS
curl http://localhost:3001/

# Test from external (using IP)
curl http://72.62.196.30:3001/
```

### 12. Send Test Notification
```bash
curl -X POST http://72.62.196.30:3001/api/send-notification \
  -H "Content-Type: application/json" \
  -H "X-ADMIN-KEY: selvagam-admin-key-2024" \
  -d '{
    "title": "Test Notification",
    "body": "FCM API is working!",
    "topic": "drivers"
  }'
```

## Monitoring

### Check Service Status
```bash
sudo systemctl status fcm-notification
```

### View Logs
```bash
sudo journalctl -u fcm-notification -f
```

### Restart Service
```bash
sudo systemctl restart fcm-notification
```

## Troubleshooting

### Service won't start
```bash
# Check logs
sudo journalctl -u fcm-notification -n 50

# Check if port 3001 is in use
sudo netstat -tulpn | grep 3001

# Verify Node.js is installed
node --version
npm --version
```

### Nginx errors
```bash
# Test configuration
sudo nginx -t

# Check Nginx logs
sudo tail -f /var/log/nginx/error.log
```

### Firebase credentials error
```bash
# Verify file exists and has correct permissions
ls -la /root/fcm-notification-api/firebase-credentials.json
chmod 600 /root/fcm-notification-api/firebase-credentials.json
```

## API Endpoints

### Base URL
- Local (from VPS): `http://localhost:3001`
- External (from anywhere): `http://72.62.196.30:3001`
- With Domain (optional): Configure Nginx reverse proxy with your domain

### Endpoints
1. **Health Check**: `GET /`
2. **Send to Topic**: `POST /api/send-notification`
3. **Send to Device**: `POST /api/send-notification-device`

## Security Notes
- API Key: `selvagam-admin-key-2024` (required in `X-ADMIN-KEY` header)
- Firebase credentials are stored securely on the server
- CORS is enabled for all origins (consider restricting in production)
