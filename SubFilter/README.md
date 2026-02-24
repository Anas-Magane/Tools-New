# SubFilter - Subdomain Status Code Filter

SubFilter is a powerful bash script designed for bug bounty hunters and security researchers to filter and analyze subdomains based on HTTP status codes from httpx output.

##  Features

-  Filter subdomains by specific status codes (200, 301, 302, 401, 403, 404, 500, etc.)
-  View summary statistics of all status codes
-  Filter by technology (Apache, Nginx, Dynatrace, etc.)
-  Filter by page title
-  Extract URLs for further scanning
-  Run nuclei scans directly on filtered targets
-  Export results to organized files

##  Installation

### Linux / WSL (Windows Subsystem for Linux)

```bash
# Clone the repository
git clone https://github.com/AnasEducation/SubFilter.git
cd SubFilter

# Make the script executable
chmod +x SubFilter.sh

# Optional: Move to PATH for global use
sudo cp SubFilter.sh /usr/local/bin/subfilter

# Prerequisites
Make sure you have these tools installed:

```bash
# Required
- httpx (https://github.com/projectdiscovery/httpx)
- grep, awk, sed (built-in)

# Optional (for advanced features)
- nuclei (https://github.com/projectdiscovery/nuclei)
```
# Basic Usage

## Run with default input file (live_subs.txt)
./SubFilter.sh

## Specify custom input file
./SubFilter.sh your_httpx_output.txt

