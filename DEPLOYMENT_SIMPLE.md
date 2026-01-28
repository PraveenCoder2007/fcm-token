# 🚀 Quick Deployment - FCM Notification API

## Option 1: Direct IP Access (Simplest - No Domain Required)

This method runs the API directly on port 3001, accessible via `http://72.62.196.30:3001`

### Steps:

1. **Upload files to VPS**
```bash
# From your local machine
scp -r d:\fcm-notification-api\fcm-notification-api\* root@72.62.196.30:/root/fcm-notification-api/
```

2. **SSH into VPS**
```bash
ssh root@72.62.196.30
```

3. **Install dependencies**
```bash
cd /root/fcm-notification-api
npm install
```

4. **Create systemd service**
```bash
sudo cp fcm-notification.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable fcm-notification
sudo systemctl start fcm-notification
```

5. **Open firewall port**
```bash
sudo ufw allow 3001/tcp
sudo ufw status
```

6. **Test the API**
```bash
# From VPS
curl http://localhost:3001/

# From your local machine
curl http://72.62.196.30:3001/
```

7. **Send test notification**
```bash
curl -X POST http://72.62.196.30:3001/api/send-notification \
  -H "Content-Type: application/json" \
  -H "X-ADMIN-KEY: selvagam-admin-key-2024" \
  -d '{
    "title": "Test",
    "body": "FCM API Working!",
    "topic": "drivers"
  }'
```

### Your API will be available at:
- **Base URL**: `http://72.62.196.30:3001`
- **Send Notification**: `POST http://72.62.196.30:3001/api/send-notification`
- **Send to Device**: `POST http://72.62.196.30:3001/api/send-notification-device`

---

## Option 2: With Custom Domain (Optional)

If you want to use a domain like `fcm.yourdomain.com`:

1. **Point your domain to VPS**
   - Add A record: `fcm.yourdomain.com` → `72.62.196.30`

2. **Configure Nginx**
```bash
sudo nano /etc/nginx/sites-available/fcm-notification
```

Paste this configuration (replace `fcm.yourdomain.com` with your domain):
```nginx
server {
    listen 80;
    server_name fcm.yourdomain.com;

    location / {
        proxy_pass http://localhost:3001/;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_cache_bypass $http_upgrade;
    }
}
```

3. **Enable site**
```bash
sudo ln -s /etc/nginx/sites-available/fcm-notification /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

4. **Test**
```bash
curl http://fcm.yourdomain.com/
```

---

## Monitoring Commands

```bash
# Check service status
sudo systemctl status fcm-notification

# View logs
sudo journalctl -u fcm-notification -f

# Restart service
sudo systemctl restart fcm-notification

# Stop service
sudo systemctl stop fcm-notification
```

---

## Integration with Your App

Use this base URL in your admin panel or mobile app:
```
http://72.62.196.30:3001
```

Example API call from your app:
```javascript
const response = await fetch('http://72.62.196.30:3001/api/send-notification', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'X-ADMIN-KEY': 'selvagam-admin-key-2024'
  },
  body: JSON.stringify({
    title: 'New Booking',
    body: 'You have a new ride request',
    topic: 'drivers'
  })
});
```
