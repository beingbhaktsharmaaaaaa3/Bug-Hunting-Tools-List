# 🛡️ BugBountyKit — All-in-One Bug Bounty Tools Installer

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Kali%20Linux-blue?style=for-the-badge&logo=linux" />
  <img src="https://img.shields.io/badge/Tools-60%2B-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Maintained-Yes-brightgreen?style=for-the-badge" />
</p>

<p align="center">
  <b>One script. One run. Every tool you need for professional bug bounty hunting.</b><br/>
  Auto-detects what's already installed. Skips it. Installs the rest.
</p>

---

## 📦 What's Inside

| Category | Tools Count | Coverage |
|---|---|---|
| 🔍 Reconnaissance & OSINT | 25+ | Subdomains, DNS, IP, Wayback, JS Analysis |
| 🗂️ Enumeration | 15+ | Dirs, Params, APIs, Cloud, Git Secrets |
| 🌐 Web Application Attacks | 20+ | SQLi, XSS, SSRF, SSTI, LFI, CORS, Smuggling |
| 💣 Exploitation | 15+ | Metasploit, PrivEsc, Passwords, Network |
| 📚 Wordlists | 4 packs | SecLists, PayloadsAllTheThings, FuzzDB, Assetnote |
| 🔧 Utilities | 10+ | Notify, Proxify, GF patterns, Aliases |

---

## ⚡ Quick Start

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/BugBountyKit.git
cd BugBountyKit

# Make executable and run as root
chmod +x setup.sh
sudo bash setup.sh
```

> ⏱️ Estimated time: **15–30 minutes** depending on your internet speed.  
> ✅ Safe to re-run — already installed tools are skipped automatically.

-----------------------------------------------------------

## 🔍 RECON & OSINT TOOLS

### Subdomain Enumeration
| Tool | Description | Install Method |
|---|---|---|
| [Subfinder](https://github.com/projectdiscovery/subfinder) | Fast passive subdomain discovery | Go |
| [Assetfinder](https://github.com/tomnomnom/assetfinder) | Find subdomains from various sources | Go |
| [Amass](https://github.com/owasp-amass/amass) | In-depth DNS enumeration & OSINT | Go |
| [Sublist3r](https://github.com/aboul3la/Sublist3r) | Subdomain enumeration via search engines | APT |
| [PureDNS](https://github.com/d3mondev/puredns) | Fast DNS bruteforcing & resolving | Go |
| [ShuffleDNS](https://github.com/projectdiscovery/shuffledns) | Massdns wrapper for active subdomain enum | Go |
| [Dnsx](https://github.com/projectdiscovery/dnsx) | Fast DNS toolkit | Go |
| [Subzy](https://github.com/PentestPad/subzy) | Subdomain takeover checker | Go |

### DNS, Ports & Network
| Tool | Description | Install Method |
|---|---|---|
| [Nmap](https://nmap.org/) | Network mapping and port scanner | APT |
| [Masscan](https://github.com/robertdavidgraham/masscan) | World's fastest port scanner | APT |
| [Naabu](https://github.com/projectdiscovery/naabu) | Fast port scanner by ProjectDiscovery | Go |
| [Tlsx](https://github.com/projectdiscovery/tlsx) | TLS data gathering | Go |
| [Asnmap](https://github.com/projectdiscovery/asnmap) | ASN to IP range mapping | Go |
| [Mapcidr](https://github.com/projectdiscovery/mapcidr) | CIDR range operations | Go |
| [Cdncheck](https://github.com/projectdiscovery/cdncheck) | Detect CDN/WAF/cloud providers | Go |
| Dnsenum / Dnsrecon | DNS record enumeration | APT |

### HTTP Probing & Tech Detection
| Tool | Description | Install Method |
|---|---|---|
| [Httpx](https://github.com/projectdiscovery/httpx) | Fast HTTP probing with rich output | Go |
| [WhatWeb](https://github.com/urbanadventurer/WhatWeb) | Website fingerprinting | APT |
| [Wafw00f](https://github.com/EnableSecurity/wafw00f) | WAF detection and fingerprinting | APT |
| [Gowitness](https://github.com/sensepost/gowitness) | Web screenshot utility | Go |
| [EyeWitness](https://github.com/RedSiege/EyeWitness) | Screenshot websites and RDP | APT |

### OSINT
| Tool | Description | Install Method |
|---|---|---|
| [theHarvester](https://github.com/laramies/theHarvester) | Email, name, subdomain OSINT | APT |
| [Recon-ng](https://github.com/lanmaster53/recon-ng) | Full OSINT framework | APT |
| [Shodan CLI](https://github.com/achillean/shodan-python) | Search internet-exposed devices | pip |
| [github-subdomains](https://github.com/gwen001/github-subdomains) | Find subdomains via GitHub search | Go |
| [SocialHunter](https://github.com/utkusen/socialhunter) | Broken social media link checker | Go |

### URL Mining & Crawling
| Tool | Description | Install Method |
|---|---|---|
| [Waybackurls](https://github.com/tomnomnom/waybackurls) | Fetch URLs from Wayback Machine | Go |
| [Gau](https://github.com/lc/gau) | Get all URLs from AlienVault, Wayback, CommonCrawl | Go |
| [Katana](https://github.com/projectdiscovery/katana) | Next-gen web crawler & spider | Go |
| [Hakrawler](https://github.com/hakluke/hakrawler) | Fast web crawler for endpoints | Go |
| [Uro](https://github.com/s0md3v/uro) | Deduplicate URL lists | pip |
| [Anew](https://github.com/tomnomnom/anew) | Append unique lines only | Go |
| [Unfurl](https://github.com/tomnomnom/unfurl) | Pull URL components out | Go |
| [Qsreplace](https://github.com/tomnomnom/qsreplace) | Replace query string values | Go |

### JavaScript Analysis
| Tool | Description | Install Method |
|---|---|---|
| [GetJS](https://github.com/003random/getJS) | Fetch all JS files from a site | Go |
| [Subjs](https://github.com/lc/subjs) | Fetch JS files from URLs | Go |
| [JSLuice](https://github.com/BishopFox/jsluice) | Extract URLs/secrets from JS | Go |
| [SecretFinder](https://github.com/m4ll0k/SecretFinder) | Find API keys, secrets in JS | Git + pip |
| [LinkFinder](https://github.com/GerbenJavado/LinkFinder) | Discover endpoints in JS files | Git + pip |

-----------------------------------------------

## 🗂️ ENUMERATION TOOLS

### Directory & File Fuzzing
| Tool | Description | Install Method |
|---|---|---|
| [FFUF](https://github.com/ffuf/ffuf) | Fast web fuzzer | Go |
| [Gobuster](https://github.com/OJ/gobuster) | Directory/DNS/S3 bruteforcer | APT |
| [Dirb](https://github.com/v0re/dirb) | Web content scanner | APT |
| [Dirsearch](https://github.com/maurosoria/dirsearch) | Web path scanner | pip |

### Parameter Discovery
| Tool | Description | Install Method |
|---|---|---|
| [Arjun](https://github.com/s0md3v/Arjun) | HTTP parameter discovery | pip |
| [x8](https://github.com/Sh1Yo/x8) | Hidden parameter discovery | Go |
| [ParamSpider](https://github.com/devanshbatham/ParamSpider) | Parameter mining from wayback | Git |

### API & Cloud Enumeration
| Tool | Description | Install Method |
|---|---|---|
| [Kiterunner](https://github.com/assetnote/kiterunner) | API route discovery | Go |
| [S3Scanner](https://github.com/sa7mon/S3Scanner) | Open S3 bucket scanner | Git |
| [cloud_enum](https://github.com/initstring/cloud_enum) | Multi-cloud OSINT | Git |
| AWS CLI | Amazon AWS interaction | pip |

### Secret & Code Scanning
| Tool | Description | Install Method |
|---|---|---|
| [Gitleaks](https://github.com/gitleaks/gitleaks) | Git secret scanning | Go |
| [TruffleHog](https://github.com/trufflesecurity/trufflehog) | Find leaked credentials in git | APT |
| [GitDorker](https://github.com/obheda12/GitDorker) | GitHub dork automator | Go |

---

## 🌐 WEB APPLICATION ATTACK TOOLS

### Vulnerability Scanners
| Tool | Description | Install Method |
|---|---|---|
| [Nuclei](https://github.com/projectdiscovery/nuclei) | Template-based vuln scanner | Go |
| [Nikto](https://github.com/sullo/nikto) | Web server scanner | APT |
| [WPScan](https://github.com/wpscanteam/wpscan) | WordPress vulnerability scanner | APT |
| [OWASP ZAP](https://www.zaproxy.org/) | Full web app security scanner | APT |
| [Wapiti](https://wapiti-scanner.github.io/) | Web vulnerability scanner | pip |

### SQL Injection
| Tool | Description | Install Method |
|---|---|---|
| [SQLMap](https://github.com/sqlmapproject/sqlmap) | Automatic SQL injection detection | APT |
| [Ghauri](https://github.com/r0oth3x49/ghauri) | Advanced SQLi detection & exploitation | Git |

### XSS (Cross-Site Scripting)
| Tool | Description | Install Method |
|---|---|---|
| [Dalfox](https://github.com/hahwul/dalfox) | Fast XSS scanner | Go |
| [XSStrike](https://github.com/s0md3v/XSStrike) | Advanced XSS fuzzer | Git |
| [Kxss](https://github.com/tomnomnom/hacks) | Find reflected XSS params | Go |
| [Bxss](https://github.com/ethicalhackingplayground/bxss) | Blind XSS injector | Go |

### SSRF
| Tool | Description | Install Method |
|---|---|---|
| [SSRFuzz](https://github.com/ryandamour/ssrfuzz) | SSRF fuzzer | Go |
| [Gopherus](https://github.com/tarunkant/Gopherus) | Generate Gopher payloads for SSRF | Git |
| [Interactsh](https://github.com/projectdiscovery/interactsh) | OOB interaction server (SSRF/XXE) | Go |

### SSTI, LFI, XXE
| Tool | Description | Install Method |
|---|---|---|
| [Tplmap](https://github.com/epinna/tplmap) | SSTI detection & exploitation | Git |
| [SSTImap](https://github.com/vladko312/SSTImap) | SSTI scanner | APT |
| [LFISuite](https://github.com/D35m0nd142/LFISuite) | LFI scanner & exploiter | Git |
| [DotDotPwn](https://github.com/wireghoul/dotdotpwn) | Path traversal fuzzer | Git |
| [XXEinjector](https://github.com/enjoiz/XXEinjector) | XXE exploitation | Git |

### CORS, Open Redirect, Smuggling
| Tool | Description | Install Method |
|---|---|---|
| [CORScanner](https://github.com/chenjj/CORScanner) | CORS misconfiguration scanner | Git |
| [Corsy](https://github.com/s0md3v/Corsy) | CORS misconfiguration scanner | Go |
| [Oralyzer](https://github.com/r0075h3ll/Oralyzer) | Open redirect analyzer | Git |
| [Smuggler](https://github.com/defparam/smuggler) | HTTP request smuggling tester | Git |
| [h2csmuggler](https://github.com/BishopFox/h2csmuggler) | HTTP/2 cleartext smuggling | Git |
| [bypass-403](https://github.com/iamj0ker/bypass-403) | 403 bypass techniques | Go |

### Proxies & Interception
| Tool | Description | Install Method |
|---|---|---|
| [Burp Suite](https://portswigger.net/burp) | Industry-standard web proxy | APT |
| [mitmproxy](https://mitmproxy.org/) | Interactive TLS-capable proxy | APT |

---

## 💣 EXPLOITATION TOOLS

| Tool | Description |
|---|---|
| [Metasploit Framework](https://www.metasploit.com/) | Industry-standard exploit framework |
| [ExploitDB / searchsploit](https://www.exploit-db.com/) | Local exploit database search |
| [BeEF](https://beefproject.com/) | Browser Exploitation Framework |
| [LinPEAS](https://github.com/carlospolop/PEASS-ng) | Linux privilege escalation scripts |
| [Hydra](https://github.com/vanhauser-thc/thc-hydra) | Network login bruteforcer |
| [Hashcat](https://hashcat.net/) | Password cracking (GPU) |
| [John the Ripper](https://www.openwall.com/john/) | Password cracker |
| [Responder](https://github.com/lgandx/Responder) | LLMNR/NBT-NS poisoner |
| [Bettercap](https://www.bettercap.org/) | Network attack & monitoring |

---

## 📚 WORDLISTS INCLUDED

| Wordlist | Location | Size |
|---|---|---|
| [SecLists](https://github.com/danielmiessler/SecLists) | `~/wordlists/SecLists/` | ~1.5 GB |
| [PayloadsAllTheThings](https://github.com/swisskyrepo/PayloadsAllTheThings) | `~/wordlists/PayloadsAllTheThings/` | ~100 MB |
| [FuzzDB](https://github.com/fuzzdb-project/fuzzdb) | `~/wordlists/fuzzdb/` | ~50 MB |
| [Assetnote DNS list](https://wordlists.assetnote.io/) | `~/wordlists/assetnote/` | ~50 MB |
| Trickest DNS Resolvers | `~/wordlists/resolvers.txt` | Small |

---

## 🔧 UTILITY TOOLS & ALIASES

After install, these aliases are available in your shell:

```bash
subs example.com                        # Run subfinder
livecheck < subdomains.txt             # Probe live hosts with httpx
portscan 192.168.1.1                   # Full nmap scan
fuzz -u https://example.com/FUZZ      # FFUF with default wordlist
vulscan -l hosts.txt                   # Nuclei scan
xsscheck https://site.com?q=test      # Dalfox XSS check
sqlcheck "https://site.com?id=1"      # SQLMap scan
screenshot https://site.com           # Gowitness screenshot
secrets https://github.com/org/repo   # TruffleHog git scan
```

GF patterns (for parameter-based hunting):
```bash
cat urls.txt | gf xss
cat urls.txt | gf sqli
cat urls.txt | gf ssrf
cat urls.txt | gf redirect
cat urls.txt | gf lfi
```

---

## 🗺️ Typical Bug Bounty Workflow

```
1. RECON
   subfinder -d target.com -o subs.txt
   cat subs.txt | httpx -o live.txt
   naabu -l live.txt -o ports.txt

2. CRAWL & URL MINING
   katana -l live.txt -o urls.txt
   cat live.txt | waybackurls >> urls.txt
   cat live.txt | gau >> urls.txt

3. PARAMETER HUNTING
   cat urls.txt | uro | gf xss > xss_params.txt
   cat urls.txt | uro | gf sqli > sqli_params.txt
   arjun -i live.txt -oT params.txt

4. VULNERABILITY SCANNING
   nuclei -l live.txt -t ~/nuclei-templates -o nuclei.txt
   dalfox file xss_params.txt -o xss.txt
   sqlmap -m sqli_params.txt --batch --dbs

5. JS ANALYSIS
   cat live.txt | getJS | anew js_files.txt
   cat js_files.txt | python3 ~/tools/SecretFinder/SecretFinder.py -i -o cli

6. REPORTING
   # Compile findings from all output files
```

---

## ⚙️ API Key Configuration

Several tools work better with API keys. After install, configure them:

```bash
# Subfinder — supports 20+ sources
nano ~/.config/subfinder/config.yaml

# Shodan
shodan init YOUR_API_KEY

# GitHub (for github-subdomains)
export GITHUB_TOKEN="your_token"
```

Recommended free API keys to get:
- **Shodan** → https://shodan.io
- **Chaos (ProjectDiscovery)** → https://chaos.projectdiscovery.io
- **SecurityTrails** → https://securitytrails.com
- **VirusTotal** → https://virustotal.com
- **GitHub Token** → https://github.com/settings/tokens

---

## 🖥️ System Requirements

| Requirement | Minimum | Recommended |
|---|---|---|
| OS | Kali Linux 2023+ | Kali Linux 2024/2025 |
| RAM | 4 GB | 8+ GB |
| Disk | 20 GB free | 50+ GB |
| Internet | Required | Fast broadband |
| Privileges | sudo / root | root |

> Also works on **Ubuntu 20.04+**, **Debian 11+**, and **Parrot OS** — some APT packages may differ.

---

## 🔄 Updating Tools

```bash
# Update all Go tools
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
# ... (re-run setup.sh — it skips already installed tools)

# Update nuclei templates
nuclei -update-templates

# Update SecLists
cd ~/wordlists/SecLists && git pull

# Update apt tools
sudo apt update && sudo apt upgrade -y
```

---

## ⚠️ Legal Disclaimer

> **This toolkit is intended for authorized security testing and bug bounty hunting only.**
>
> - ✅ Only test systems you have **explicit written permission** to test
> - ✅ Follow the rules of each bug bounty program's scope
> - ❌ Do NOT use these tools against systems without authorization
> - ❌ Unauthorized use may violate computer crime laws in your jurisdiction
>
> The author is not responsible for any misuse or damage caused by this toolkit.

---

## 🤝 Contributing

Contributions are welcome! To add a tool:

1. Fork this repo
2. Add the tool in the appropriate section of `setup.sh`
3. Update this `README.md` with the tool info
4. Open a Pull Request

---

## 📜 License

MIT License — see [LICENSE](LICENSE) for details.

---

<p align="center">
  Made with ❤️ for the bug bounty community<br/>
  <b>Star ⭐ this repo if it helped you!</b>
</p>
