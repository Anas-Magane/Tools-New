#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# File containing httpx output (default: live_subs.txt)
INPUT_FILE="${1:-live_subs.txt}"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo -e "${RED}[!] Error: File $INPUT_FILE not found!${NC}"
    echo "Usage: $0 [httpx_output_file]"
    echo "Default: live_subs.txt"
    exit 1
fi

# Function to show logo and menu
show_menu() {
    clear
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}    ███████╗██╗   ██╗██████╗ ███████╗██╗██╗     ████████╗███████╗██████╗ ${NC}"
    echo -e "${GREEN}    ██╔════╝██║   ██║██╔══██╗██╔════╝██║██║     ╚══██╔══╝██╔════╝██╔══██╗${NC}"
    echo -e "${GREEN}    ███████╗██║   ██║██████╔╝█████╗  ██║██║        ██║   █████╗  ██████╔╝${NC}"
    echo -e "${GREEN}    ╚════██║██║   ██║██╔══██╗██╔══╝  ██║██║        ██║   ██╔══╝  ██╔══██╗${NC}"
    echo -e "${GREEN}    ███████║╚██████╔╝██████╔╝██║     ██║███████╗   ██║   ███████╗██║  ██║${NC}"
    echo -e "${GREEN}    ╚══════╝ ╚═════╝ ╚═════╝ ╚═╝     ╚═╝╚══════╝   ╚═╝   ╚══════╝╚═╝  ╚═╝${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${YELLOW}              SubFilter - Subdomain Filter Tool v1.0${NC}"
    echo -e "${BLUE}                 Created by: Anas Education${NC}"
    echo -e "${PURPLE}             Target: The Target${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${WHITE}Input file:${GREEN} $INPUT_FILE${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}Choose status code to filter:${NC}"
    echo "1) 200 - OK"
    echo "2) 301 - Moved Permanently"
    echo "3) 302 - Found (Redirect)"
    echo "4) 401 - Unauthorized (Basic Auth)"
    echo "5) 403 - Forbidden"
    echo "6) 404 - Not Found"
    echo "7) 500 - Internal Server Error"
    echo "8) 502/503 - Server Errors"
    echo "9) Custom status code"
    echo "10) Show all with status codes"
    echo "11) Show unique status codes summary"
    echo "12) Filter by multiple status codes"
    echo "13) Filter by technology (Dynatrace, Apache, Nginx, etc.)"
    echo "14) Filter by title"
    echo "0) Exit"
    echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
}

# Function to filter by status code
filter_by_status() {
    local status=$1
    local output_file="subdomains_${status}.txt"
    
    echo -e "${YELLOW}[*] Filtering for status code: ${GREEN}$status${NC}"
    
    # Pattern matching for different status formats
    grep -E "\[$status\]|$status" "$INPUT_FILE" > "$output_file"
    
    local count=$(wc -l < "$output_file")
    if [ $count -gt 0 ]; then
        echo -e "${GREEN}[+] Found $count subdomains with status $status${NC}"
        echo -e "${CYAN}Results saved to: $output_file${NC}"
        echo ""
        echo -e "${YELLOW}Top 10 results:${NC}"
        head -n 10 "$output_file"
        echo ""
        echo -e "${BLUE}Do you want to:${NC}"
        echo "1) Extract only URLs to a file"
        echo "2) Run nuclei scan on these targets"
        echo "3) Run httpx again for more details"
        echo "4) Back to menu"
        read -p "Choice: " sub_choice
        
        case $sub_choice in
            1)
                awk '{print $1}' "$output_file" > "urls_${status}.txt"
                echo -e "${GREEN}[+] URLs extracted to urls_${status}.txt${NC}"
                ;;
            2)
                echo -e "${YELLOW}[*] Running nuclei scan...${NC}"
                awk '{print $1}' "$output_file" | nuclei -t ~/nuclei-templates/ -o "nuclei_${status}.txt"
                ;;
            3)
                echo -e "${YELLOW}[*] Running detailed httpx scan...${NC}"
                awk '{print $1}' "$output_file" | ~/go/bin/httpx -title -tech-detect -status-code -ip -cname -o "detailed_${status}.txt"
                ;;
            4)
                return
                ;;
        esac
    else
        echo -e "${RED}[-] No subdomains found with status $status${NC}"
        rm -f "$output_file"
    fi
    
    echo -e "${CYAN}───────────────────────────────────────────────────────${NC}"
    read -p "Press Enter to continue..."
}

# Function to show summary
show_summary() {
    clear
    show_menu
    echo -e "${YELLOW}[*] Status code summary:${NC}"
    echo -e "${CYAN}════════════════════════════════════════════${NC}"
    
    # Extract all status codes and count them
    grep -oE '\[[0-9]{3}\]' "$INPUT_FILE" | sort | uniq -c | sort -rn | while read count status; do
        case $status in
            "[200]") color=$GREEN ;;
            "[301]"|[302]) color=$BLUE ;;
            "[401]"|[403]) color=$RED ;;
            "[404]") color=$YELLOW ;;
            "[500]"|[502]|[503]) color=$PURPLE ;;
            *) color=$NC ;;
        esac
        echo -e "${color}$status: $count subdomains${NC}"
    done
    
    echo -e "${CYAN}════════════════════════════════════════════${NC}"
    read -p "Press Enter to continue..."
}

# Function to filter by technology
filter_by_tech() {
    clear
    show_menu
    echo -e "${YELLOW}[*] Enter technology to filter (e.g., Apache, Nginx, Dynatrace):${NC}"
    read tech
    
    grep -i "$tech" "$INPUT_FILE" > "tech_${tech}.txt"
    count=$(wc -l < "tech_${tech}.txt")
    echo -e "${GREEN}[+] Found $count subdomains using $tech${NC}"
    echo -e "${CYAN}Results saved to: tech_${tech}.txt${NC}"
    head -n 10 "tech_${tech}.txt"
    read -p "Press Enter to continue..."
}

# Function to filter by title
filter_by_title() {
    clear
    show_menu
    echo -e "${YELLOW}[*] Enter title text to search for:${NC}"
    read title
    
    grep -i "$title" "$INPUT_FILE" > "title_${title}.txt"
    count=$(wc -l < "title_${title}.txt")
    echo -e "${GREEN}[+] Found $count subdomains with title containing '$title'${NC}"
    echo -e "${CYAN}Results saved to: title_${title}.txt${NC}"
    head -n 10 "title_${title}.txt"
    read -p "Press Enter to continue..."
}

# Function to filter multiple status codes
filter_multiple() {
    clear
    show_menu
    echo -e "${YELLOW}[*] Enter status codes separated by space (e.g., 200 302 401):${NC}"
    read -a statuses
    
    output_file="subdomains_multiple.txt"
    > "$output_file"
    
    for status in "${statuses[@]}"; do
        grep -E "\[$status\]|$status" "$INPUT_FILE" >> "$output_file"
    done
    
    sort -u "$output_file" -o "$output_file"
    count=$(wc -l < "$output_file")
    echo -e "${GREEN}[+] Found $count unique subdomains${NC}"
    echo -e "${CYAN}Results saved to: $output_file${NC}"
    head -n 10 "$output_file"
    read -p "Press Enter to continue..."
}

# Main menu loop
while true; do
    show_menu
    read -p "Enter your choice [0-14]: " choice
    
    case $choice in
        1) filter_by_status "200" ;;
        2) filter_by_status "301" ;;
        3) filter_by_status "302" ;;
        4) filter_by_status "401" ;;
        5) filter_by_status "403" ;;
        6) filter_by_status "404" ;;
        7) filter_by_status "500" ;;
        8) 
            clear
            show_menu
            echo -e "${YELLOW}[*] Filtering server errors...${NC}"
            grep -E "\[50[0-9]\]" "$INPUT_FILE" > "subdomains_50x.txt"
            count=$(wc -l < "subdomains_50x.txt")
            echo -e "${GREEN}[+] Found $count subdomains with server errors${NC}"
            head -n 10 "subdomains_50x.txt"
            read -p "Press Enter to continue..."
            ;;
        9)
            clear
            show_menu
            echo -e "${YELLOW}[*] Enter custom status code:${NC}"
            read custom
            filter_by_status "$custom"
            ;;
        10)
            clear
            show_menu
            echo -e "${YELLOW}[*] All subdomains with status codes:${NC}"
            cat "$INPUT_FILE"
            echo ""
            read -p "Press Enter to continue..."
            ;;
        11) show_summary ;;
        12) filter_multiple ;;
        13) filter_by_tech ;;
        14) filter_by_title ;;
        0) 
            clear
            echo -e "${GREEN}"
            echo "    ╔════════════════════════════════════════╗"
            echo "    ║  Thank you for using SubFilter!       ║"
            echo "    ║  Happy Bug Hunting!               ║"
            echo "    ║  - Anas Education                     ║"
            echo "    ╚════════════════════════════════════════╝"
            echo -e "${NC}"
            exit 0
            ;;
        *) 
            echo -e "${RED}Invalid option!${NC}" 
            read -p "Press Enter to continue..." 
            ;;
    esac
done