#  Xfuzzer - Ultimate HTTP Brute Force Tool

![Version](https://img.shields.io/badge/version-3.1-green)
![License](https://img.shields.io/badge/license-MIT-blue)
![Platform](https://img.shields.io/badge/platform-Linux-lightgrey)

**Xfuzzer** is a high-performance HTTP brute force tool designed for penetration testing and CTF challenges. Built with Bash for maximum speed and efficiency.

##  Features

-  **High Performance**: Multi-threaded processing
-  **Dual Mode**: Brute force usernames OR passwords
-  **Smart Defaults**: JSON + Random User-Agent enabled by default
-  **Progress Tracking**: Real-time progress indicators
-  **Colorful Output**: Easy-to-read colored terminal output
-  **Results Export**: Save successful results to file
-  **Lightweight**: Pure Bash - no dependencies

## 🛠️ Installation

### Quick Install
```bash
git clone https://github.com/yourusername/Xfuzzer-Tool.git
cd Xfuzzer-Tool
chmod +x install.sh
./install.sh
```

### Manual Install
```bash
git clone https://github.com/yourusername/Xfuzzer-Tool.git
cd Xfuzzer-Tool
chmod +x Xfuzzer.sh
```

##  Quick Start

### Brute Force Passwords (Most Common)
```bash
./Xfuzzer.sh --mode=2 --pass-wordlist=wordlists/common_passwords.txt --fixed-user=admin http://target.com/login
```

### Brute Force Usernames
```bash
./Xfuzzer.sh --mode=1 --user-wordlist=wordlists/common_users.txt --fixed-pass=password123 http://target.com/login
```

##  Usage Examples

### Basic Usage
```bash
# Brute force passwords with default settings
./Xfuzzer.sh --mode=2 --pass-wordlist=passwords.txt --fixed-user=admin http://target.com/login

# Brute force usernames
./Xfuzzer.sh --mode=1 --user-wordlist=users.txt --fixed-pass=password123 http://target.com/login
```

### Advanced Usage
```bash
# Custom headers and verbose output
./Xfuzzer.sh --mode=2 --pass-wordlist=rockyou.txt --fixed-user=admin \
  -H="Authorization: Bearer token" -H="X-Custom: value" \
  -v -t=30 --timeout=10 http://target.com/login

# Save results to file
./Xfuzzer.sh --mode=2 --pass-wordlist=passwords.txt --fixed-user=admin \
  -o=results.txt http://target.com/login

# Custom data format (non-JSON)
./Xfuzzer.sh --mode=2 --pass-wordlist=passwords.txt --fixed-user=admin \
  --data-raw="username=admin&password=FUZZ&submit=login" \
  http://target.com/login
```

##  Default Settings

Xfuzzer comes with smart defaults:
-  `Content-Type: application/json`
-  Random User-Agent enabled
-  20 threads for optimal performance
-  5-second timeout per request

##  Modes

### Mode 1: Brute Force Usernames
- Fixed password
- Variable usernames from wordlist
- Perfect for finding valid users

### Mode 2: Brute Force Passwords  
- Fixed username
- Variable passwords from wordlist
- Most common use case

##  Output Example

![Xfuzzer Demo](demo.png)

```text
╔══════════════════════════════════════════╗
║               XFUZZ v3.1                 ║
║         Ultimate Brute Forcer            ║
║           by Anas Education              ║
╚══════════════════════════════════════════╝

[*] Configuration:
[*] Mode: 2 
[*] Attack: Brute Force Passwords
[*] Pass Wordlist: /usr/share/wordlists/rockyou.txt
[*] Fixed Username: admin
[*] Target: http://target.com/login
[*] Threads: 20

╔══════════════════════════════════════╗
║             SUCCESS!                 ║
╚══════════════════════════════════════╝

[+] Password Found: P@ssw0rd123
[+] HTTP Code: 200
[+] Response: {"status":"success","message":"Login successful"}
[+] Time elapsed: 45s
```

##  Options

| Option | Description | Default |
|--------|-------------|---------|
| `--mode` | 1=Usernames, 2=Passwords | **Required** |
| `--user-wordlist` | Wordlist for usernames | - |
| `--pass-wordlist` | Wordlist for passwords | - |
| `--fixed-user` | Fixed username (mode 2) | - |
| `--fixed-pass` | Fixed password (mode 1) | - |
| `-H, --header` | Custom headers | JSON enabled |
| `--no-random-ua` | Disable random User-Agent | Enabled |
| `-t, --threads` | Number of threads | 20 |
| `--timeout` | Request timeout | 5s |
| `-v, --verbose` | Verbose output | Disabled |
| `-o, --output` | Save results to file | - |

##  Troubleshooting

**Tool not working?**
- Ensure target URL is accessible
- Check if wordlist path is correct
- Verify credentials format matches target

**Slow performance?**
- Reduce thread count with `-t=10`
- Increase timeout with `--timeout=10`
- Use smaller wordlists first

##  Contributing

We welcome contributions! Please feel free to submit pull requests, report bugs, or suggest new features.

##  License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

##  Disclaimer

This tool is intended for:
- Penetration testing with proper authorization
- CTF challenges and educational purposes
- Security research

**Never use this tool against systems you don't own or without explicit permission.**

---

**Made with ❤️ by Anas Education**

For questions and support: [GitHub Issues](https://github.com/Anas-Magane/Tools/Xfuzzer-Tool/issues)