#!/bin/bash

Linux Multi-User RBAC & Special Permissions Setup


1. Create departmental groups

sudo groupadd devs
sudo groupadd ops
sudo groupadd auditors

2. Create users with home directories and Bash shells

sudo useradd -m -s /bin/bash -G devs alice
sudo useradd -m -s /bin/bash -G devs dave
sudo useradd -m -s /bin/bash -G ops bob
sudo useradd -m -s /bin/bash -G auditors charlie

3. Set initial passwords non-interactively

echo "alice:Pass123!" | sudo chpasswd
echo "dave:Pass123!" | sudo chpasswd
echo "bob:Pass123!" | sudo chpasswd
echo "charlie:Pass123!" | sudo chpasswd

4. Create departmental directories and assign ownership

sudo mkdir -p /company/dev_projects /company/ops_logs
sudo chown root:devs /company/dev_projects
sudo chown root:ops /company/ops_logs

5. Apply SGID (2) + Sticky Bit (1) + rwxrwx--- (770)

sudo chmod 3770 /company/dev_projects
sudo chmod 3770 /company/ops_logs

6. Verify configuration

id alice && id bob && id charlie
ls -ld /company/*
