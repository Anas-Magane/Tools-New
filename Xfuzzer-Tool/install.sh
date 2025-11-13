#!/bin/bash
# Xfuzzer Installer

echo "🔧 Installing Xfuzzer..."

# Check if curl is installed
if ! command -v curl &> /dev/null; then
    echo " Installing curl..."
    sudo apt update && sudo apt install -y curl
fi

# Make Xfuzzer executable
chmod +x Xfuzzer.sh

# Create user agents file if not exists
if [ ! -f "user_agents.txt" ]; then
    echo " Creating user agents file..."
    cat > user_agents.txt << 'EOF'
Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36
Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36
Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:89.0) Gecko/20100101 Firefox/89.0
Mozilla/5.0 (iPhone; CPU iPhone OS 14_6 like Mac OS X) AppleWebKit/605.1.15
EOF
fi

# Download sample wordlists
echo " Downloading sample wordlists..."
if [ ! -f "wordlists/common_passwords.txt" ]; then
    curl -s -o wordlists/common_passwords.txt https://raw.githubusercontent.com/danielmiessler/SecLists/master/Passwords/Common-Credentials/10-million-password-list-top-1000.txt
fi

if [ ! -f "wordlists/common_users.txt" ]; then
    curl -s -o wordlists/common_users.txt https://raw.githubusercontent.com/danielmiessler/SecLists/master/Usernames/top-usernames-shortlist.txt
fi

echo " Installation completed!"
echo " Usage: ./Xfuzzer.sh --mode=2 --pass-wordlist=wordlists/common_passwords.txt --fixed-user=admin http://target.com/login"