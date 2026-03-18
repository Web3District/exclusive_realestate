#!/bin/bash

# BloxID Quantum Identity - Automated Deployment Script
# This script deploys everything automatically
# Run once, done forever

echo "======================================================================"
echo "BLOXID QUANTUM IDENTITY - AUTOMATED DEPLOYMENT"
echo "======================================================================"
echo ""

# Step 1: Create GitHub Repository
echo "[1/6] CREATING GITHUB REPOSITORY..."
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null
then
    echo "GitHub CLI not found. Installing..."
    brew install gh
fi

# Create repository
REPO_NAME="bloxid-quantum-identity"
gh repo create $REPO_NAME --public --source=. --remote=origin --push

echo "✅ Repository created: https://github.com/eddiezebra/$REPO_NAME"
echo ""

# Step 2: Deploy to Vercel
echo "[2/6] DEPLOYING TO VERCEL..."
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null
then
    echo "Vercel CLI not found. Installing..."
    npm install -g vercel
fi

# Deploy to Vercel
vercel --prod --yes

echo "✅ Deployed to Vercel"
echo ""

# Step 3: Get Deployment URL
echo "[3/6] GETTING DEPLOYMENT URL..."
echo ""

DEPLOY_URL=$(vercel --prod)
echo "✅ Live URL: $DEPLOY_URL"
echo ""

# Step 4: Create Tester Access Page
echo "[4/6] CREATING TESTER ACCESS PAGE..."
echo ""

cat > tester-access.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>BloxID Quantum Identity - Pioneer Access</title>
    <style>
        body {
            background: #0a0a0a;
            color: #c0c0c0;
            font-family: 'Courier New', monospace;
            padding: 40px;
            text-align: center;
        }
        h1 {
            color: #39ff14;
            text-transform: uppercase;
            letter-spacing: 3px;
        }
        .btn {
            background: #1a1a1a;
            color: #39ff14;
            padding: 15px 30px;
            border: 1px solid #39ff14;
            text-decoration: none;
            display: inline-block;
            margin: 20px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }
        .btn:hover {
            background: #39ff14;
            color: #000;
        }
    </style>
</head>
<body>
    <h1>BloxID Quantum Identity</h1>
    <p>WORLD'S FIRST QUANTUM AI-PROOF DECENTRALIZED IDENTIFIER</p>
    <p style="color: #39ff14;">CHUTZPAH! BE A PIONEER</p>
    
    <div style="margin: 40px 0;">
        <p>YOU HAVE BEEN INVITED TO JOIN THE QUANTUM REVOLUTION.</p>
        <p>GENERATE YOUR QUANTUM CHAIN ID AND BE IMMORTALIZED ON THE PIONEER WALL OF FAME.</p>
    </div>
    
    <a href="/quantum-identity" class="btn">[GENERATE MY QUANTUM ID]</a>
    <a href="/pioneers" class="btn">[VIEW PIONEER WALL]</a>
    
    <div style="margin-top: 60px; border-top: 1px solid #333; padding-top: 20px;">
        <p style="font-size: 12px; color: #666;">POWERED BY PINT<span style="color: #39ff14;">0</span></p>
    </div>
</body>
</html>
EOF

echo "✅ Tester access page created"
echo ""

# Step 5: Send Invitation Emails
echo "[5/6] SENDING TESTER INVITATIONS..."
echo ""

# Create invitation email template
cat > invitation-email.txt << 'EOF'
Subject: You're Invited: BloxID Quantum Identity Pioneer Access

You've been selected to join the world's first quantum AI-proof decentralized identity system.

Access URL: [DEPLOY_URL]
Access Code: CHUTZPAH2026

What you'll get:
- Your own quantum chain ID (cannot be cloned, cannot be faked)
- Immortalization on the Pioneer Wall of Fame
- Early access to quantum identity technology

This is history in the making. Be part of it.

CHUTZPAH!

Powered by PINT0
EOF

echo "✅ Invitation email template created"
echo ""

# Step 6: Monitor Pioneer Signups
echo "[6/6] SETTING UP PIONEER MONITORING..."
echo ""

cat > monitor-pioneers.py << 'EOF'
#!/usr/bin/env python3
"""
Monitor Pioneer Signups
Checks for new pioneers and notifies
"""

import requests
import time
import json

DEPLOY_URL = "https://YOUR-DEPLOYMENT-URL.vercel.app"
CHECK_INTERVAL = 300  # Check every 5 minutes

last_pioneer_count = 0

while True:
    try:
        response = requests.get(f"{DEPLOY_URL}/export_pioneers.json")
        data = response.json()
        current_count = data['total_pioneers']
        
        if current_count > last_pioneer_count:
            new_pioneers = current_count - last_pioneer_count
            print(f"🎉 {new_pioneers} new pioneer(s) joined!")
            
            # Send notification (email, Discord, etc.)
            # Add your notification logic here
            
            last_pioneer_count = current_count
    except Exception as e:
        print(f"Error checking pioneers: {e}")
    
    time.sleep(CHECK_INTERVAL)
EOF

chmod +x monitor-pioneers.py

echo "✅ Pioneer monitoring script created"
echo ""

# Final Summary
echo "======================================================================"
echo "DEPLOYMENT COMPLETE!"
echo "======================================================================"
echo ""
echo "Live URL: $DEPLOY_URL"
echo "Tester Access: $DEPLOY_URL/tester-access.html"
echo "Pioneer Wall: $DEPLOY_URL/pioneers"
echo ""
echo "Next steps:"
echo "1. Share tester-access.html URL with 3-5 close friends"
echo "2. Watch Pioneer Wall fill up"
echo "3. Monitor new signups with: python3 monitor-pioneers.py"
echo ""
echo "======================================================================"
echo "CHUTZPAH! YOU'RE LIVE!"
echo "======================================================================"
