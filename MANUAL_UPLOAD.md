# Manual GitHub Upload Guide

Since Git push is being blocked by GitHub's secret scanning, please upload the files manually:

## Option 1: Upload via GitHub Web Interface

1. **Go to your repository**: https://github.com/PraveenCoder2007/fcm

2. **Click "Add file" → "Upload files"**

3. **Drag and drop these files/folders**:
   - `src/` folder (with both server.js files)
   - `package.json`
   - `package-lock.json`
   - `fcm-notification.service`
   - `README.md`
   - `DEPLOYMENT_SIMPLE.md`
   - `deploy.sh`
   - `firebase-credentials.json.example`
   - `.gitignore`

4. **DO NOT upload**:
   - `firebase-credentials.json` (keep this file locally - you'll create it on the VPS)
   - `node_modules/` folder

5. **Commit the files**

## Option 2: Use GitHub Desktop

1. Download GitHub Desktop
2. Clone the repository
3. Copy the files (except firebase-credentials.json)
4. Commit and push

## After Upload - Deploy to VPS

Once files are on GitHub, SSH into your VPS and run:

```bash
# Clone the repository
cd /root
git clone https://github.com/PraveenCoder2007/fcm.git fcm-notification-api
cd fcm-notification-api

# Install dependencies
npm install

# Create Firebase credentials file
nano firebase-credentials.json
# Paste your Firebase service account JSON and save (Ctrl+X, Y, Enter)

# Setup and start the service
sudo cp fcm-notification.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable fcm-notification
sudo systemctl start fcm-notification
sudo systemctl status fcm-notification

# Open firewall
sudo ufw allow 3001/tcp

# Test
curl http://localhost:3001/
```

Your API will be available at: `http://72.62.196.30:3001`
