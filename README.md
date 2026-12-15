***Linux Multi-User Role-Based Access Control (RBAC) Lab


-->Project Overview

Implemented departmental Role-Based Access Control (RBAC) and Linux special directory permissions (SGID and Sticky Bit) on Ubuntu Server to enforce the Principle of Least Privilege and secure multi-user collaboration.

-->Lab Environment

• Operating System: Ubuntu Server 24.04 LTS

• Virtualization: VMware Workstation

• Core Utilities: groupadd, useradd, chpasswd, chown, chmod, sudo

-->Implementation Architecture

1. Departmental User & Group Provisioning

Created isolated departmental groups and mapped dedicated user accounts with Bash login shells:

• devs group: alice, dave

• ops group: bob

• auditors group: charlie

2. Shared Directory Security (chmod 3770)

Configured departmental directories (/company/dev_projects and /company/ops_logs) owned by root:<department> with octal mode 3770 (rwxrws--T):

• Owner & Group (770): Full read, write, and execute permissions (rwx) for root and assigned department members; zero access (---) for unauthorized users.

• SGID Bit (2): Enforces group inheritance so any new file created inside /company/dev_projects automatically belongs to the devs group rather than the creator's private primary group.

• Sticky Bit (1): Protects shared workspace integrity by preventing team members from deleting or renaming files owned by other users in the same department.

-->Validation & Security Testing

Executed functional access tests to verify policy enforcement:
1. Authorized Collaboration: Verified alice (devs) can create files inside /company/dev_projects with automatic devs group inheritance.

2. Cross-Department Isolation: Verified alice receives Permission denied when attempting to list /company/ops_logs.

3. Sticky Bit Deletion Protection: Verified dave (devs) receives Operation not permitted when attempting to delete alice's file (app.py) inside /company/dev_projects.

Proof of Work

• [Users_and_Permissions](./linux_RBAC/screenshots/01_users_and_permissions.png) — User/group mappings and rwxrws--T directory permissions.

• [Access denial and Sticky Bit](./linux_RBAC/screenshots/02_rbac_sticky_bit_verification.png) — Access denial and Sticky Bit enforcement tests.




Linux Patch Management & Web Services Deployment


Overview

Configured automated security patching and deployed an Apache2 web server with local DNS resolution and UFW firewall rules on Ubuntu Server.

What Was Done

• Patch Management: Updated system repositories (apt), cleaned obsolete dependencies, and enabled unattended-upgrades for automated daily security patching.
• Web Server Deployment: Installed and enabled apache2 via systemd, deployed a custom HTML landing page, and verified active listening on TCP port 80 using ss -tulnp.
• Firewall & Local DNS: Configured UFW to allow HTTP traffic and mapped intranet.local in /etc/hosts, validating reachability with curl -I.

