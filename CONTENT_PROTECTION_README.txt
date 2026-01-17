===============================================================================
                    WINDOWS 10 CONTENT PROTECTION MODULE
                   Malicious Website & Malware Protection
                              Version 1.0
===============================================================================

OVERVIEW
--------
This module adds comprehensive protection against malicious websites, malware,
phishing, browser hijacking, and other internet-based threats. It implements
multiple layers of defense based on security best practices.

Based on security research regarding common attack vectors including:
- Malware distribution networks
- SSL/TLS hijacking and man-in-the-middle attacks
- Browser redirects and pop-up malware
- Fake download buttons and codec installers
- Phishing and credential theft sites
- Cryptomining malware
- Tracking and fingerprinting networks
- Non-consensual content distribution
- Tech support scams

===============================================================================
PROTECTION LAYERS
===============================================================================

1. HOSTS FILE BLOCKING (win10_content_protection_hosts.txt)
   ---------------------------------------------------------
   Blocks at DNS level - prevents connections to malicious domains

   Protections include:
   ✓ Malware distribution networks (TrafficJunky, ExoClick, etc.)
   ✓ Browser hijackers (sweet-page, delta-homes, qone8, etc.)
   ✓ Fake antivirus and scareware
   ✓ Phishing sites mimicking PayPal, Amazon, Microsoft, etc.
   ✓ Cryptomining malware (CoinHive, JSEcoin, CryptoLoot, etc.)
   ✓ Aggressive pop-up and notification spam
   ✓ Fake download buttons and codec scams
   ✓ Malicious URL shorteners and redirectors
   ✓ Tracking networks (DoubleClick, Criteo, Taboola, etc.)
   ✓ Tech support scams
   ✓ Mobile redirectors and forced app installs
   ✓ Adware and bundleware distributors
   ✓ Unwanted auto-play video ads

2. BROWSER SECURITY HARDENING (win10_browser_protection.ps1)
   ----------------------------------------------------------
   PowerShell script that configures Windows security features

   Protections include:
   ✓ Disables SSL 2.0, SSL 3.0, TLS 1.0, TLS 1.1 (insecure protocols)
   ✓ Enables TLS 1.2 and TLS 1.3 only (secure connections)
   ✓ Configures Internet Explorer security zones
   ✓ Enables Windows Defender SmartScreen filter
   ✓ Blocks dangerous file types from execution
   ✓ Secures download folder with automatic scanning
   ✓ Disables Flash, Java, and other insecure plugins
   ✓ Enables Attack Surface Reduction (ASR) rules:
     - Blocks executable content from email and webmail
     - Blocks Office applications from creating child processes
     - Blocks JavaScript/VBScript from launching executables
     - Blocks obfuscated scripts
     - Blocks untrusted executables
     - Protects against credential theft
     - Blocks USB-based threats
     - Prevents WMI persistence attacks
   ✓ Configures DNS over HTTPS (DoH) for privacy
   ✓ Enables firewall logging for security monitoring

3. REGISTRY SECURITY SETTINGS (win10_content_protection.reg)
   ----------------------------------------------------------
   Registry modifications for system-wide protection

   Protections include:
   ✓ Enhanced SmartScreen protection with override prevention
   ✓ Internet Zone security hardening
   ✓ File attachment manager - marks files from Internet
   ✓ Disables AutoRun/AutoPlay (prevents USB malware)
   ✓ Disables Windows Script Host (blocks .vbs, .js malware)
   ✓ Blocks Office macros from Internet sources
   ✓ Enables Network Protection (blocks malicious IPs/domains)
   ✓ Enables Exploit Protection
   ✓ Enables Controlled Folder Access (ransomware protection)
   ✓ Blocks Adobe Flash Player
   ✓ Disables weak SSL/TLS ciphers and protocols
   ✓ Configures Software Restriction Policies

===============================================================================
INSTALLATION INSTRUCTIONS
===============================================================================

METHOD 1: QUICK INSTALL (Recommended for most users)
-----------------------------------------------------
1. Right-click "win10_content_protection.cmd"
2. Select "Run as administrator"
3. This applies the hosts file protection automatically

METHOD 2: FULL PROTECTION (Maximum security)
--------------------------------------------
Step 1 - Apply Hosts File Protection:
   Run: win10_content_protection.cmd (as Administrator)

Step 2 - Apply Registry Security Settings:
   Right-click: win10_content_protection.reg -> Merge
   OR run: reg import win10_content_protection.reg

Step 3 - Run Browser Protection Script:
   Right-click PowerShell as Administrator, then run:
   Set-ExecutionPolicy RemoteSigned -Scope Process -Force
   .\win10_browser_protection.ps1

Step 4 - Restart your computer for all changes to take effect

METHOD 3: MANUAL INSTALLATION
------------------------------
Hosts File Only:
1. Open: C:\Windows\System32\drivers\etc\hosts (as Administrator)
2. Append contents of: win10_content_protection_hosts.txt
3. Save and close
4. Run: ipconfig /flushdns

===============================================================================
WHAT EACH FILE DOES
===============================================================================

win10_content_protection_hosts.txt
  - DNS blocklist of malicious domains
  - Prevents your computer from connecting to these sites
  - Categories: malware, phishing, tracking, crypto miners, etc.

win10_content_protection.cmd
  - Automated installer for hosts file protection
  - Creates backup of existing hosts file
  - Appends protection entries
  - Flushes DNS cache

win10_browser_protection.ps1
  - PowerShell script for browser security hardening
  - Configures Windows Defender, SmartScreen, SSL/TLS
  - Enables Attack Surface Reduction rules
  - Requires PowerShell as Administrator

win10_content_protection.reg
  - Registry settings for system-wide security
  - Internet Explorer/Edge security zones
  - File execution policies
  - AutoRun/AutoPlay protection
  - Office macro blocking

===============================================================================
VERIFICATION
===============================================================================

To verify protection is active:

1. Check hosts file:
   type C:\Windows\System32\drivers\etc\hosts
   (should contain entries from content protection)

2. Test DNS blocking:
   ping trafficjunky.com
   (should resolve to 0.0.0.0 if protected)

3. Check TLS settings:
   Run: Get-TlsCipherSuite
   (should show only TLS 1.2+ cipher suites)

4. Verify SmartScreen:
   Navigate to: Windows Security -> App & browser control
   (SmartScreen should be enabled and set to Block)

===============================================================================
UNINSTALL / ROLLBACK
===============================================================================

To remove content protection:

1. Restore original hosts file:
   copy /Y C:\Windows\System32\drivers\etc\hosts.backup C:\Windows\System32\drivers\etc\hosts
   ipconfig /flushdns

2. Restore registry (if you created a backup before applying):
   Right-click your registry backup -> Merge

3. Re-enable protocols (if needed):
   Manually edit registry or use IISCrypto tool

===============================================================================
COMPATIBILITY
===============================================================================

✓ Windows 10 (all editions)
✓ Windows 11
✓ Windows Server 2016/2019/2022

Some features require:
- Windows 10 version 1709 or later (Attack Surface Reduction)
- Windows 11 or Server 2022 (TLS 1.3 support)
- Windows Defender (for SmartScreen and ASR rules)

Does NOT interfere with:
- Normal web browsing
- Legitimate software downloads
- Windows Update
- Microsoft services
- Corporate VPNs

May block:
- Known malware distribution networks
- Aggressive advertising networks
- Tracking and analytics (enhances privacy)
- Some piracy-related sites (protects against malware)

===============================================================================
RECOMMENDED ADDITIONAL PROTECTIONS
===============================================================================

Browser Extensions (Install these for additional protection):
1. uBlock Origin - Advanced content blocker
2. Privacy Badger - Tracker blocker
3. HTTPS Everywhere - Force encrypted connections
4. NoScript - JavaScript control (advanced users)

Best Practices:
✓ Keep Windows and all software updated
✓ Use strong, unique passwords for each account
✓ Enable Two-Factor Authentication (2FA) where available
✓ Use a password manager (Bitwarden, KeePass, 1Password)
✓ Verify HTTPS (padlock icon) before entering sensitive data
✓ Never download from untrusted sources
✓ Never disable SmartScreen warnings without verification
✓ Be suspicious of unexpected email attachments
✓ Don't click links in unsolicited emails
✓ Regular backups of important data

===============================================================================
TECHNICAL DETAILS
===============================================================================

How Hosts File Blocking Works:
- Maps malicious domains to 0.0.0.0 (localhost null route)
- DNS queries are resolved before they reach network
- Faster than DNS-based blocking (no network lookup)
- Works even if DNS is compromised
- Cannot be bypassed by malware using the same domains

Attack Surface Reduction (ASR):
- Windows Defender feature introduced in Windows 10 1709
- Blocks common attack vectors used by malware
- Rules can be set to: Enabled (block), Audit (log only), Disabled
- Works at kernel level, difficult for malware to bypass

SSL/TLS Hardening:
- Disables protocols with known vulnerabilities:
  * SSL 2.0 - DROWN attack, weak ciphers
  * SSL 3.0 - POODLE attack
  * TLS 1.0 - BEAST attack, weak ciphers
  * TLS 1.1 - deprecated, limited cipher support
- Enables modern secure protocols:
  * TLS 1.2 - Industry standard since 2008
  * TLS 1.3 - Latest standard, improved performance & security

SmartScreen Filter:
- Cloud-based reputation system
- Checks downloaded files against known malware database
- Warns users about suspicious executables
- Protects against phishing websites
- Application reputation prevents unknown software execution

===============================================================================
TROUBLESHOOTING
===============================================================================

Q: A legitimate website is blocked?
A: Edit C:\Windows\System32\drivers\etc\hosts and remove that entry
   Then run: ipconfig /flushdns

Q: Some sites show SSL/TLS errors after applying?
A: These sites use outdated security. Use at your own risk or contact
   the site administrator to upgrade their security.

Q: Attack Surface Reduction blocks legitimate software?
A: Run PowerShell as admin and disable specific rules:
   Remove-MpPreference -AttackSurfaceReductionRules_Ids <RULE_ID>
   (Rule IDs are shown in win10_browser_protection.ps1)

Q: Performance impact?
A: Minimal. Hosts file blocking is faster than DNS lookups.
   ASR rules have negligible performance impact.

Q: Can I use this with other security software?
A: Yes. This complements (not replaces) antivirus software.
   Works alongside Windows Defender, Norton, Kaspersky, etc.

Q: Does this work with VPN?
A: Yes. Hosts file applies before VPN routing.
   Some corporate VPNs may override DNS settings.

===============================================================================
UPDATES
===============================================================================

Malicious domains are constantly evolving. To update:

1. Download latest version of these files
2. Re-run win10_content_protection.cmd
3. Flush DNS: ipconfig /flushdns

Check for updates at:
[Repository URL or update source]

===============================================================================
SECURITY RESEARCH REFERENCES
===============================================================================

This protection module is based on research regarding:
- OWASP Top 10 Web Application Security Risks
- MITRE ATT&CK Framework (Common attack techniques)
- CVE Database (Known vulnerabilities)
- Security researcher blogs and threat intelligence
- Malware analysis from VirusTotal, URLhaus, PhishTank
- Browser security best practices from Mozilla, Google, Microsoft

===============================================================================
LICENSE & DISCLAIMER
===============================================================================

This software is provided "as is" without warranty of any kind.
Use at your own risk. Always backup your system before applying
security modifications.

The authors are not responsible for:
- Blocked legitimate websites (rare but possible)
- Incompatibility with specific software
- Any system instability (test in VM first if concerned)

This is free software. You may redistribute and modify it.

===============================================================================
SUPPORT
===============================================================================

For issues, questions, or suggestions:
- Check TROUBLESHOOTING section above
- Review Windows Event Viewer for security logs
- Test in Safe Mode with Networking if issues occur
- Restore from backup if critical problems arise

===============================================================================
CHANGELOG
===============================================================================

Version 1.0 (2026-01-17)
- Initial release
- 300+ malicious domains blocked
- Browser security hardening script
- Registry security settings
- Attack Surface Reduction rules
- SSL/TLS protocol hardening
- Comprehensive documentation

===============================================================================
                              END OF DOCUMENTATION
===============================================================================
