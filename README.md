# FCM Notification API

Firebase Cloud Messaging (FCM) notification server for sending push notifications to mobile apps.

## 🚀 Quick Setup on VPS

### 1. Clone this repository
```bash
cd /root
git clone https://github.com/PraveenCoder2007/fcm.git fcm-notification-api
cd fcm-notification-api
```

### 2. Create Firebase Credentials File
Create `firebase-credentials.json` with your Firebase service account credentials:

```bash
nano firebase-credentials.json
```

Paste your Firebase service account JSON (download from Firebase Console → Project Settings → Service Accounts)

### 3. Install Dependencies
```bash
npm install
```

### 4. Setup Systemd Service
```bash
sudo cp fcm-notification.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable fcm-notification
sudo systemctl start fcm-notification
sudo systemctl status fcm-notification
```

### 5. Open Firewall Port
```bash
sudo ufw allow 3001/tcp
```

### 6. Test the API
```bash
# Local test
curl http://localhost:3001/

# External test
curl http://YOUR_VPS_IP:3001/
```

## 📡 API Endpoints

**Base URL**: `http://YOUR_VPS_IP:3001`

### Send Notification to Topic
```bash
POST /api/send-notification
Headers:
  Content-Type: application/json
  X-ADMIN-KEY: selvagam-admin-key-2024

Body:
{
  "title": "Notification Title",
  "body": "Notification message",
  "topic": "drivers"
}
```

### Send Notification to Device
```bash
POST /api/send-notification-device
Headers:
  Content-Type: application/json
  X-ADMIN-KEY: selvagam-admin-key-2024

Body:
{
  "title": "Notification Title",
  "body": "Notification message",
  "token": "DEVICE_FCM_TOKEN"
}
```

## 🔧 Monitoring

```bash
# Check service status
sudo systemctl status fcm-notification

# View logs
sudo journalctl -u fcm-notification -f

# Restart service
sudo systemctl restart fcm-notification
```

## ⚠️ Important Notes

- **Firebase credentials are NOT included in this repository** for security reasons
- You must create `firebase-credentials.json` manually on the VPS
- The API runs on port 3001 (HTTP, no HTTPS)
- API key for authentication: `selvagam-admin-key-2024`

## 📁 Project Structure

```
fcm-notification-api/
├── src/
│   ├── server.js              # Main server (Firebase Admin SDK)
│   └── fcm-v1-server.js       # Alternative server (FCM HTTP v1 API)
├── package.json
├── fcm-notification.service   # Systemd service file
└── firebase-credentials.json  # (Create this manually - NOT in Git)
```

## 🚀 Start Commands

```bash
# Start with Firebase Admin SDK
npm start

# Start with FCM HTTP v1 API
npm run start:v1
```