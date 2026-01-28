# Push to GitHub Instructions

The repository has branch protection rules. Please push manually:

## Steps:

1. **Open PowerShell in this directory**
   ```powershell
   cd d:\fcm-notification-api\fcm-notification-api
   ```

2. **Disable branch protection temporarily**
   - Go to: https://github.com/PraveenCoder2007/fcm/settings/branches
   - Delete or disable the branch protection rule for `main`

3. **Push the code**
   ```powershell
   git push -u origin main
   ```

4. **Or create a new branch and push**
   ```powershell
   git checkout -b initial-setup
   git push -u origin initial-setup
   ```
   Then merge it via GitHub Pull Request

## Alternative: Manual Upload

If Git push doesn't work, you can:

1. **Zip the files**
   - Right-click on `d:\fcm-notification-api\fcm-notification-api` folder
   - Send to > Compressed (zipped) folder

2. **Upload to GitHub**
   - Go to https://github.com/PraveenCoder2007/fcm
   - Click "Add file" > "Upload files"
   - Drag and drop all files

## Files to Push:
- ✅ src/
- ✅ package.json
- ✅ package-lock.json
- ✅ firebase-credentials.json
- ✅ fcm-notification.service
- ✅ README.md
- ✅ DEPLOYMENT.md
- ✅ DEPLOYMENT_SIMPLE.md
- ✅ .gitignore
- ❌ node_modules/ (excluded by .gitignore)
