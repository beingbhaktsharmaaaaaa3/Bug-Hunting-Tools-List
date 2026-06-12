#!/bin/bash
# ============================================================
#   BugBountyKit - All-in-One Bug Bounty Tools Installer
#   GitHub: https://github.com/YOUR_USERNAME/BugBountyKit
#   Author: YOUR_NAME
#   License: MIT
# ============================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

TOOLS_DIR="$HOME/tools"
GO_VERSION="1.22.4"

banner() {
cat << 'EOF'
  ____              ____                        _         _  _____ _   
 | __ ) _   _  __ _| __ )  ___  _   _ _ __ | |_ _   _| |/ /(_) |_ 
 |  _ \| | | |/ _` |  _ \ / _ \| | | | '_ \| __| | | | ' /  | | __|
 | |_) | |_| | (_| | |_) | (_) | |_| | | | | |_| |_| | . \  | | |_ 
 |____/ \__,_|\__, |____/ \___/ \__,_|_| |_|\__|\__, |_|\_\ |_|\__|
               |___/                              |___/                

         All-in-One Bug Bounty Tools Installer for Kali Linux
         -------------------------------------------------------
EOF
}

log_info()    { echo -e "${CYAN}[*]${NC} $1"; }
log_success() { echo -e "${GREEN}[+]${NC} $1"; }
log_warn()    { echo -e "${YELLOW}[!]${NC} $1"; }
log_error()   { echo -e "${RED}[-]${NC} $1"; }
log_section() { echo -e "\n${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"; echo -e "${BOLD}${CYAN}  $1${NC}"; echo -e "${BOLD}${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"; }

# Track install counts
INSTALLED=0
SKIPPED=0
FAILED=0

check_root() {
    if [[ $EUID -ne 0 ]]; then
        log_error "Please run this script as root: sudo bash setup.sh"
        exit 1
    fi
}

apt_install() {
    local pkg=$1
    if dpkg -s "$pkg" &>/dev/null; then
        log_warn "$pkg is already installed — skipping"
        ((SKIPPED++))
    else
        log_info "Installing $pkg..."
        if apt-get install -y "$pkg" &>/dev/null; then
            log_success "$pkg installed"
            ((INSTALLED++))
        else
            log_error "Failed to install $pkg"
            ((FAILED++))
        fi
    fi
}

go_install() {
    local tool_name=$1
    local import_path=$2
    local binary_name=${3:-$tool_name}

    if command -v "$binary_name" &>/dev/null || [[ -f "$HOME/go/bin/$binary_name" ]]; then
        log_warn "$tool_name already installed — skipping"
        ((SKIPPED++))
    else
        log_info "Installing $tool_name via Go..."
        if sudo -u "$SUDO_USER" bash -c "export PATH=\$PATH:/usr/local/go/bin:\$HOME/go/bin; go install -v $import_path 2>&1" | tail -1 | grep -q ""; then
            log_success "$tool_name installed"
            ((INSTALLED++))
        else
            log_error "Failed to install $tool_name"
            ((FAILED++))
        fi
    fi
}

pip_install() {
    local pkg=$1
    if pip3 show "$pkg" &>/dev/null 2>&1; then
        log_warn "$pkg (pip) already installed — skipping"
        ((SKIPPED++))
    else
        log_info "Installing $pkg via pip..."
        if pip3 install "$pkg" --break-system-packages -q 2>/dev/null; then
            log_success "$pkg installed"
            ((INSTALLED++))
        else
            log_error "Failed to install $pkg"
            ((FAILED++))
        fi
    fi
}

git_clone_install() {
    local name=$1
    local repo=$2
    local dest="$TOOLS_DIR/$name"
    local extra_cmd=$3

    if [[ -d "$dest" ]]; then
        log_warn "$name already cloned — skipping"
        ((SKIPPED++))
    else
        log_info "Cloning $name..."
        if git clone --depth=1 "$repo" "$dest" &>/dev/null; then
            [[ -n "$extra_cmd" ]] && (cd "$dest" && eval "$extra_cmd" &>/dev/null)
            log_success "$name cloned to $dest"
            ((INSTALLED++))
        else
            log_error "Failed to clone $name"
            ((FAILED++))
        fi
    fi
}

# ─────────────────────────────────────────────────────────────
#  STEP 1: SYSTEM UPDATE
# ─────────────────────────────────────────────────────────────
setup_system() {
    log_section "STEP 1: Updating System"
    apt-get update -qq && apt-get upgrade -y -qq
    apt-get install -y -qq \
        curl wget git vim nano unzip tar build-essential \
        python3 python3-pip python3-venv pipx \
        libssl-dev libffi-dev libpcap-dev \
        ncat netcat-traditional dnsutils whois \
        jq chromium ruby ruby-dev cargo \
        libcurl4-openssl-dev libxml2-dev libxslt1-dev \
        2>/dev/null
    log_success "System updated and base packages installed"

    mkdir -p "$TOOLS_DIR"
    mkdir -p "$HOME/wordlists"
}

# ─────────────────────────────────────────────────────────────
#  STEP 2: GO LANGUAGE
# ─────────────────────────────────────────────────────────────
setup_go() {
    log_section "STEP 2: Go Language Setup"
    if command -v go &>/dev/null; then
        log_warn "Go $(go version | awk '{print $3}') already installed — skipping"
    else
        log_info "Installing Go $GO_VERSION..."
        wget -q "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -O /tmp/go.tar.gz
        tar -C /usr/local -xzf /tmp/go.tar.gz
        rm /tmp/go.tar.gz

        # Add to PATH for root and the real user
        for RCFILE in /root/.bashrc /root/.zshrc /home/$SUDO_USER/.bashrc /home/$SUDO_USER/.zshrc; do
            [[ -f "$RCFILE" ]] && grep -q "go/bin" "$RCFILE" || echo 'export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin' >> "$RCFILE"
        done
        export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin
        log_success "Go $GO_VERSION installed"
    fi
}

# ─────────────────────────────────────────────────────────────
#  STEP 3: RECONNAISSANCE TOOLS
# ─────────────────────────────────────────────────────────────
install_recon() {
    log_section "STEP 3: Reconnaissance & OSINT Tools"

    # ── Subdomain Enumeration ──────────────────────────────
    log_info "--- Subdomain Enumeration ---"
    go_install "subfinder"      "github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
    go_install "assetfinder"    "github.com/tomnomnom/assetfinder@latest"
    go_install "amass"          "github.com/owasp-amass/amass/v4/...@master"
    go_install "findomain"      "github.com/Findomain/Findomain@latest"     # binary via apt fallback
    apt_install "sublist3r"
    go_install "puredns"        "github.com/d3mondev/puredns/v2@latest"
    go_install "shuffledns"     "github.com/projectdiscovery/shuffledns/cmd/shuffledns@latest"
    go_install "dnsx"           "github.com/projectdiscovery/dnsx/cmd/dnsx@latest"
    go_install "subzy"          "github.com/PentestPad/subzy@latest"        # subdomain takeover check
    go_install "tko-subs"       "github.com/anshumanbh/tko-subs@latest"

    # ── DNS & IP Recon ─────────────────────────────────────
    log_info "--- DNS & IP Recon ---"
    apt_install "nmap"
    apt_install "masscan"
    go_install  "naabu"         "github.com/projectdiscovery/naabu/v2/cmd/naabu@latest"
    apt_install "dnsenum"
    apt_install "dnsrecon"
    go_install  "mapcidr"       "github.com/projectdiscovery/mapcidr/cmd/mapcidr@latest"
    go_install  "cdncheck"      "github.com/projectdiscovery/cdncheck/cmd/cdncheck@latest"
    go_install  "tlsx"          "github.com/projectdiscovery/tlsx/cmd/tlsx@latest"
    go_install  "asnmap"        "github.com/projectdiscovery/asnmap/cmd/asnmap@latest"
    apt_install "whois"

    # ── HTTP Probing & Tech Detection ──────────────────────
    log_info "--- HTTP Probing & Tech Detection ---"
    go_install  "httpx"         "github.com/projectdiscovery/httpx/cmd/httpx@latest"
    go_install  "gowitness"     "github.com/sensepost/gowitness@latest"
    apt_install "whatweb"
    apt_install "wafw00f"
    go_install  "wappalyzergo"  "github.com/projectdiscovery/wappalyzergo/cmd/update-fingerprints@latest" "update-fingerprints"

    # ── OSINT ──────────────────────────────────────────────
    log_info "--- OSINT ---"
    apt_install "theHarvester"
    apt_install "recon-ng"
    apt_install "maltego"
    pip_install "shodan"
    go_install  "github-subdomains" "github.com/gwen001/github-subdomains@latest"
    go_install  "socialhunter"  "github.com/utkusen/socialhunter@latest"

    # ── URL & Wayback Mining ───────────────────────────────
    log_info "--- URL Mining & Wayback ---"
    go_install  "waybackurls"   "github.com/tomnomnom/waybackurls@latest"
    go_install  "gau"           "github.com/lc/gau/v2/cmd/gau@latest"
    go_install  "katana"        "github.com/projectdiscovery/katana/cmd/katana@latest"
    go_install  "hakrawler"     "github.com/hakluke/hakrawler@latest"
    pip_install "uro"
    go_install  "anew"          "github.com/tomnomnom/anew@latest"
    go_install  "unfurl"        "github.com/tomnomnom/unfurl@latest"
    go_install  "qsreplace"     "github.com/tomnomnom/qsreplace@latest"

    # ── JavaScript Analysis ────────────────────────────────
    log_info "--- JavaScript Analysis ---"
    go_install  "getJS"         "github.com/003random/getJS/v2@latest"
    go_install  "subjs"         "github.com/lc/subjs@latest"
    go_install  "jsluice"       "github.com/BishopFox/jsluice/cmd/jsluice@latest"
    git_clone_install "SecretFinder"  "https://github.com/m4ll0k/SecretFinder.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    git_clone_install "LinkFinder"    "https://github.com/GerbenJavado/LinkFinder.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    git_clone_install "JSParser"      "https://github.com/nahamsec/JSParser.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── Screenshots & Reporting ────────────────────────────
    log_info "--- Screenshots ---"
    go_install  "gowitness"     "github.com/sensepost/gowitness@latest"
    apt_install "eyewitness"
}

# ─────────────────────────────────────────────────────────────
#  STEP 4: ENUMERATION TOOLS
# ─────────────────────────────────────────────────────────────
install_enum() {
    log_section "STEP 4: Enumeration Tools"

    # ── Directory & File Bruteforce ────────────────────────
    log_info "--- Directory & File Fuzzing ---"
    go_install  "ffuf"          "github.com/ffuf/ffuf/v2@latest"
    apt_install "gobuster"
    apt_install "dirb"
    pip_install "dirsearch"
    go_install  "feroxbuster"   "github.com/epi052/feroxbuster@latest"  # via cargo fallback
    git_clone_install "dirsearch-old" "https://github.com/maurosoria/dirsearch.git"

    # ── Parameter Discovery ────────────────────────────────
    log_info "--- Parameter Discovery ---"
    go_install  "arjun"         "github.com/s0md3v/Arjun@latest"
    pip_install "arjun"
    go_install  "x8"            "github.com/Sh1Yo/x8@latest"
    git_clone_install "ParamSpider" "https://github.com/devanshbatham/ParamSpider.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── API Enumeration ────────────────────────────────────
    log_info "--- API Recon ---"
    go_install  "kiterunner"    "github.com/assetnote/kiterunner/cmd/kr@latest"  "kr"
    pip_install "restler-fuzzer"
    go_install  "cvemap"        "github.com/projectdiscovery/cvemap/cmd/cvemap@latest"

    # ── Cloud Enumeration ──────────────────────────────────
    log_info "--- Cloud Enumeration ---"
    pip_install "cloud_enum"
    pip_install "awscli"
    go_install  "cloudflair"    "github.com/christophetd/CloudFlair@latest"
    git_clone_install "S3Scanner"   "https://github.com/sa7mon/S3Scanner.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    git_clone_install "cloud_enum"  "https://github.com/initstring/cloud_enum.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── Git / Code Secrets ─────────────────────────────────
    log_info "--- Git & Secret Scanning ---"
    apt_install "trufflehog"
    pip_install "gitleaks"
    go_install  "gitleaks"      "github.com/gitleaks/gitleaks/v8@latest"
    go_install  "gitdorker"     "github.com/obheda12/GitDorker@latest"
    git_clone_install "gitrob"  "https://github.com/michenriksen/gitrob.git"
    pip_install "truffleHog"
}

# ─────────────────────────────────────────────────────────────
#  STEP 5: WEB APPLICATION ATTACK TOOLS
# ─────────────────────────────────────────────────────────────
install_webapp() {
    log_section "STEP 5: Web Application Attack Tools"

    # ── Scanners ───────────────────────────────────────────
    log_info "--- Vulnerability Scanners ---"
    go_install  "nuclei"        "github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest"
    apt_install "nikto"
    apt_install "wpscan"
    apt_install "skipfish"
    apt_install "zaproxy"
    pip_install "wapiti3"

    # Clone + update Nuclei Templates
    if [[ ! -d "$HOME/nuclei-templates" ]]; then
        log_info "Cloning Nuclei templates..."
        git clone --depth=1 https://github.com/projectdiscovery/nuclei-templates.git "$HOME/nuclei-templates" &>/dev/null
        log_success "Nuclei templates downloaded"
    fi

    # ── SQL Injection ──────────────────────────────────────
    log_info "--- SQL Injection ---"
    apt_install "sqlmap"
    git_clone_install "ghauri"  "https://github.com/r0oth3x49/ghauri.git" \
        "pip3 install -e . --break-system-packages -q"
    git_clone_install "sqlmate" "https://github.com/s0md3v/sqlmate.git"

    # ── XSS ────────────────────────────────────────────────
    log_info "--- XSS Tools ---"
    go_install  "dalfox"        "github.com/hahwul/dalfox/v2@latest"
    go_install  "kxss"          "github.com/tomnomnom/hacks/kxss@latest"
    git_clone_install "XSStrike" "https://github.com/s0md3v/XSStrike.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    go_install  "bxss"          "github.com/ethicalhackingplayground/bxss@latest"

    # ── SSRF ────────────────────────────────────────────────
    log_info "--- SSRF Tools ---"
    go_install  "ssrfuzz"       "github.com/ryandamour/ssrfuzz@latest"
    git_clone_install "SSRFire" "https://github.com/ksharinarayanan/SSRFire.git"
    git_clone_install "Gopherus" "https://github.com/tarunkant/Gopherus.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── SSTI ────────────────────────────────────────────────
    log_info "--- SSTI Tools ---"
    git_clone_install "tplmap"  "https://github.com/epinna/tplmap.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    apt_install "sstimap"

    # ── LFI / Path Traversal ───────────────────────────────
    log_info "--- LFI / Path Traversal ---"
    git_clone_install "LFISuite" "https://github.com/D35m0nd142/LFISuite.git"
    git_clone_install "dotdotpwn" "https://github.com/wireghoul/dotdotpwn.git"

    # ── XXE ────────────────────────────────────────────────
    log_info "--- XXE Tools ---"
    git_clone_install "XXEinjector" "https://github.com/enjoiz/XXEinjector.git"

    # ── Open Redirect ─────────────────────────────────────
    log_info "--- Open Redirect ---"
    git_clone_install "Oralyzer" "https://github.com/r0075h3ll/Oralyzer.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── CORS & Header Issues ───────────────────────────────
    log_info "--- CORS Misconfiguration ---"
    go_install  "corsy"         "github.com/s0md3v/Corsy@latest"
    git_clone_install "CORScanner" "https://github.com/chenjj/CORScanner.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── Subdomain Takeover ────────────────────────────────
    log_info "--- Subdomain Takeover ---"
    go_install  "nuclei"        "github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest"  "nuclei"
    go_install  "subzy"         "github.com/PentestPad/subzy@latest"
    git_clone_install "subjack" "https://github.com/haccer/subjack.git" \
        "go build -o /usr/local/bin/subjack . 2>/dev/null"

    # ── HTTP Request Smuggling ────────────────────────────
    log_info "--- HTTP Smuggling ---"
    git_clone_install "smuggler" "https://github.com/defparam/smuggler.git"
    git_clone_install "h2csmuggler" "https://github.com/BishopFox/h2csmuggler.git"

    # ── Prototype Pollution ───────────────────────────────
    log_info "--- Prototype Pollution ---"
    git_clone_install "ppfuzz"  "https://github.com/kosmosec/ppfuzz.git" \
        "cargo build --release 2>/dev/null"

    # ── Web Proxies & Interception ────────────────────────
    log_info "--- Proxy & Traffic Tools ---"
    apt_install "burpsuite"
    apt_install "mitmproxy"
    pip_install "mitmproxy"
}

# ─────────────────────────────────────────────────────────────
#  STEP 6: EXPLOITATION FRAMEWORKS
# ─────────────────────────────────────────────────────────────
install_exploitation() {
    log_section "STEP 6: Exploitation Frameworks & Post-Exploitation"

    # ── Core Frameworks ────────────────────────────────────
    log_info "--- Exploitation Frameworks ---"
    apt_install "metasploit-framework"
    apt_install "exploitdb"
    apt_install "beef-xss"

    # ── Privilege Escalation ──────────────────────────────
    log_info "--- Privilege Escalation ---"
    git_clone_install "linpeas"     "https://github.com/carlospolop/PEASS-ng.git"
    git_clone_install "linux-exploit-suggester" "https://github.com/mzet-/linux-exploit-suggester.git"
    git_clone_install "pspy"        "https://github.com/DominicBreuker/pspy.git"

    # ── Password Attacks ──────────────────────────────────
    log_info "--- Password Attacks ---"
    apt_install "hydra"
    apt_install "hashcat"
    apt_install "john"
    apt_install "medusa"
    apt_install "crunch"

    # ── Network Exploitation ─────────────────────────────
    log_info "--- Network Tools ---"
    apt_install "wireshark"
    apt_install "tcpdump"
    apt_install "responder"
    apt_install "bettercap"

    # ── Reverse Shell Helpers ─────────────────────────────
    log_info "--- Reverse Shell & C2 ---"
    go_install  "interactsh-client" "github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest"
    git_clone_install "revshellgen" "https://github.com/mthbernardes/rsg.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"

    # ── WAF Bypass ───────────────────────────────────────
    log_info "--- WAF Bypass ---"
    git_clone_install "WAFNinja"   "https://github.com/khalilbijjou/WAFNinja.git" \
        "pip3 install -r requirements.txt --break-system-packages -q"
    go_install  "bypass-403"    "github.com/iamj0ker/bypass-403@latest"
}

# ─────────────────────────────────────────────────────────────
#  STEP 7: WORDLISTS
# ─────────────────────────────────────────────────────────────
install_wordlists() {
    log_section "STEP 7: Wordlists & Payloads"

    # SecLists
    if [[ ! -d "$HOME/wordlists/SecLists" ]]; then
        log_info "Cloning SecLists (this may take a moment)..."
        git clone --depth=1 https://github.com/danielmiessler/SecLists.git "$HOME/wordlists/SecLists" &>/dev/null
        log_success "SecLists downloaded → $HOME/wordlists/SecLists"
    else
        log_warn "SecLists already present — skipping"
    fi

    # PayloadsAllTheThings
    if [[ ! -d "$HOME/wordlists/PayloadsAllTheThings" ]]; then
        log_info "Cloning PayloadsAllTheThings..."
        git clone --depth=1 https://github.com/swisskyrepo/PayloadsAllTheThings.git "$HOME/wordlists/PayloadsAllTheThings" &>/dev/null
        log_success "PayloadsAllTheThings downloaded"
    else
        log_warn "PayloadsAllTheThings already present — skipping"
    fi

    # FuzzDB
    if [[ ! -d "$HOME/wordlists/fuzzdb" ]]; then
        log_info "Cloning FuzzDB..."
        git clone --depth=1 https://github.com/fuzzdb-project/fuzzdb.git "$HOME/wordlists/fuzzdb" &>/dev/null
        log_success "FuzzDB downloaded"
    else
        log_warn "FuzzDB already present — skipping"
    fi

    # Assetnote Wordlists (small ones only)
    if [[ ! -d "$HOME/wordlists/assetnote" ]]; then
        mkdir -p "$HOME/wordlists/assetnote"
        log_info "Downloading key Assetnote wordlists..."
        wget -q "https://wordlists-cdn.assetnote.io/data/manual/best-dns-wordlist.txt" \
            -O "$HOME/wordlists/assetnote/best-dns-wordlist.txt" && log_success "best-dns-wordlist downloaded"
    fi

    # Resolvers for PureDNS
    wget -q "https://raw.githubusercontent.com/trickest/resolvers/main/resolvers.txt" \
        -O "$HOME/wordlists/resolvers.txt" && log_success "DNS resolvers list downloaded"
}

# ─────────────────────────────────────────────────────────────
#  STEP 8: UTILITY / HELPER TOOLS
# ─────────────────────────────────────────────────────────────
install_utils() {
    log_section "STEP 8: Utility & Helper Tools"

    go_install  "gf"            "github.com/tomnomnom/gf@latest"
    go_install  "freq"          "github.com/takshal/freq@latest"
    go_install  "notify"        "github.com/projectdiscovery/notify/cmd/notify@latest"
    go_install  "proxify"       "github.com/projectdiscovery/proxify/cmd/proxify@latest"
    go_install  "dnsdumpster"   "github.com/narkopolo/dnsdumpster@latest"
    pip_install "shodan"
    pip_install "censys"
    pip_install "requests"
    pip_install "beautifulsoup4"
    pip_install "colorama"
    pip_install "pyfiglet"
    pip_install "dnspython"
    apt_install "jq"
    apt_install "parallel"

    # GF Patterns
    if [[ ! -d "$HOME/.gf" ]]; then
        log_info "Installing GF patterns..."
        git clone --depth=1 https://github.com/1ndianl33t/Gf-Patterns.git /tmp/gf-patterns &>/dev/null
        mkdir -p "$HOME/.gf"
        cp /tmp/gf-patterns/*.json "$HOME/.gf/" 2>/dev/null
        log_success "GF patterns installed"
    fi
}

# ─────────────────────────────────────────────────────────────
#  STEP 9: PATH & ALIASES
# ─────────────────────────────────────────────────────────────
setup_env() {
    log_section "STEP 9: Environment & Aliases"

    ALIAS_FILE="/home/$SUDO_USER/.bugbounty_aliases"
    cat > "$ALIAS_FILE" << 'ALIASES'
# ── BugBountyKit Aliases ──────────────────────────────────────
alias bb-recon='echo "subfinder | httpx | katana | nuclei | waybackurls | gau"'
alias subs='subfinder -d'
alias livecheck='httpx -status-code -title -tech-detect -follow-redirects'
alias portscan='nmap -sCV -T4 -p-'
alias fuzz='ffuf -w ~/wordlists/SecLists/Discovery/Web-Content/raft-medium-words.txt -u'
alias vulscan='nuclei -t ~/nuclei-templates'
alias xsscheck='dalfox url'
alias sqlcheck='sqlmap --dbs --batch -u'
alias screenshot='gowitness single'
alias secrets='trufflehog git'
export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin:$HOME/.local/bin"
export TOOLS="$HOME/tools"
export WORDLISTS="$HOME/wordlists"
ALIASES

    # Source from .bashrc / .zshrc
    for RCFILE in "/home/$SUDO_USER/.bashrc" "/home/$SUDO_USER/.zshrc" "/root/.bashrc" "/root/.zshrc"; do
        if [[ -f "$RCFILE" ]] && ! grep -q "bugbounty_aliases" "$RCFILE"; then
            echo "source $ALIAS_FILE" >> "$RCFILE"
        fi
    done

    log_success "Aliases written to $ALIAS_FILE"
}

# ─────────────────────────────────────────────────────────────
#  SUMMARY
# ─────────────────────────────────────────────────────────────
print_summary() {
    echo ""
    echo -e "${BOLD}${GREEN}╔══════════════════════════════════════════════════╗${NC}"
    echo -e "${BOLD}${GREEN}║          BugBountyKit Setup Complete!            ║${NC}"
    echo -e "${BOLD}${GREEN}╠══════════════════════════════════════════════════╣${NC}"
    echo -e "${BOLD}${GREEN}║${NC}  ✅ Installed  : ${GREEN}${INSTALLED}${NC} tools"
    echo -e "${BOLD}${GREEN}║${NC}  ⏭  Skipped   : ${YELLOW}${SKIPPED}${NC} (already present)"
    echo -e "${BOLD}${GREEN}║${NC}  ❌ Failed     : ${RED}${FAILED}${NC} tools"
    echo -e "${BOLD}${GREEN}╠══════════════════════════════════════════════════╣${NC}"
    echo -e "${BOLD}${GREEN}║${NC}  📁 Tools Dir  : ${CYAN}$TOOLS_DIR${NC}"
    echo -e "${BOLD}${GREEN}║${NC}  📚 Wordlists  : ${CYAN}$HOME/wordlists${NC}"
    echo -e "${BOLD}${GREEN}║${NC}  🧩 Nuclei TPL : ${CYAN}$HOME/nuclei-templates${NC}"
    echo -e "${BOLD}${GREEN}║${NC}  ⚙️  Aliases    : ${CYAN}source ~/.bugbounty_aliases${NC}"
    echo -e "${BOLD}${GREEN}╚══════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${YELLOW}[!] Restart your terminal or run: source ~/.bashrc${NC}"
    echo -e "${YELLOW}[!] For API keys (Shodan, Chaos, etc.) → edit ~/.config/subfinder/config.yaml${NC}"
    echo ""
}

# ─────────────────────────────────────────────────────────────
#  MAIN
# ─────────────────────────────────────────────────────────────
main() {
    clear
    banner
    check_root

    echo -e "${CYAN}Starting full bug bounty toolkit installation...${NC}"
    echo -e "${YELLOW}This may take 15-30 minutes depending on your internet speed.${NC}\n"
    sleep 2

    setup_system
    setup_go
    install_recon
    install_enum
    install_webapp
    install_exploitation
    install_wordlists
    install_utils
    setup_env
    print_summary
}

main "$@"
