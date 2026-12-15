
Linux Patch Management & Web Services Deployment


Overview

Configured automated security patching and deployed an Apache2 web server with local DNS resolution and UFW firewall rules on Ubuntu Server.

What Was Done

• Patch Management: Updated system repositories (apt), cleaned obsolete dependencies, and enabled unattended-upgrades for automated daily security patching.
• Web Server Deployment: Installed and enabled apache2 via systemd, deployed a custom HTML landing page, and verified active listening on TCP port 80 using ss -tulnp.
• Firewall & Local DNS: Configured UFW to allow HTTP traffic and mapped intranet.local in /etc/hosts, validating reachability with curl -I.

Screenshots

• screenshots/01_unattended_upgrades.png — Package upgrade and unattended-upgrades configuration.
• screenshots/02_apache_dns_curl.png — systemctl status apache2, listening port 80, and curl -I http://intranet.local output.
