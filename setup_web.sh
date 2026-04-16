#!/bin/bash

# --- VARIABLES ---
# We use variables so we only have to change the name in ONE place
USER_NAME="Joan"
BG_COLOR="lightblue"

echo "Starting deployment for $USER_NAME..."

# 1. Update and Install
sudo apt update -y && sudo apt install nginx -y

# 2. Create a custom HTML file using our variables
cat <<EOF | sudo tee /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>DevOps Lab</title>
    <style>body { background-color: $BG_COLOR; font-family: sans-serif; }</style>
</head>
<body>
    <h1>Welcome to $USER_NAME's Automated Lab!</h1>
    <p>This server was configured automatically at: $(date)</p>
</body>
</html>
EOF

echo "Done! Refresh your browser to see the changes."
