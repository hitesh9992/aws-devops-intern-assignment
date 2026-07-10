# AWS DevOps Engineer Intern Assignment

**Name:** Hitesh Yadav
**College:** Govt. Polytechnic Manesar
**Branch:** Electronics and Communication Engineering
**Email:** hiteshyadav18002@gmail.com
**Date:** 09-07-2026

A simple static website hosted on an AWS EC2 (Ubuntu) instance using Nginx.

**Live URL:** `http://<EC2-PUBLIC-IP>` (replace with your instance's public IP after launch)

---

## 1. EC2 Instance Setup

1. Log in to the [AWS Management Console](https://console.aws.amazon.com/) → EC2 → **Launch Instance**.
2. **Name:** `devops-intern-server`
3. **AMI:** Ubuntu Server 22.04 LTS (or latest LTS), 64-bit (x86)
4. **Instance type:** `t2.micro` (Free Tier eligible)
5. **Key pair:** Create a new key pair (e.g. `devops-intern-key.pem`), download and store it safely.
6. **Network settings / Security Group:** Create a new security group with these inbound rules:
   | Type | Protocol | Port | Source |
   |------|----------|------|--------|
   | SSH  | TCP | 22 | My IP (or 0.0.0.0/0 for testing) |
   | HTTP | TCP | 80 | 0.0.0.0/0 |
7. Click **Launch Instance**.
8. Note the **Public IPv4 address** from the EC2 dashboard once it's running.

### Connect via SSH
```bash
chmod 400 devops-intern-key.pem
ssh -i "devops-intern-key.pem" ubuntu@<EC2-PUBLIC-IP>
```

---

## 2. Linux Basics & Nginx Installation

```bash
# Update package lists and upgrade installed packages
sudo apt update && sudo apt upgrade -y

# Install Nginx
sudo apt install nginx -y

# Check Nginx status
sudo systemctl status nginx

# Enable Nginx to start on boot
sudo systemctl enable nginx

# Restart Nginx (after config/content changes)
sudo systemctl restart nginx

# Check disk usage
df -h

# Check memory usage
free -h

# Check running processes
top
# or
ps aux
```

At this point, visiting `http://<EC2-PUBLIC-IP>` in a browser should show the default **"Welcome to nginx!"** page.

---

## 3. Deploying the Website

The default Nginx page lives at `/var/www/html/index.nginx-debian.html`. Replace it with the custom `index.html` from this repo.

```bash
# On your local machine, copy the file to the server
scp -i "devops-intern-key.pem" index.html ubuntu@<EC2-PUBLIC-IP>:/home/ubuntu/

# Back on the EC2 instance, move it into the Nginx web root
sudo rm /var/www/html/index.nginx-debian.html
sudo mv /home/ubuntu/index.html /var/www/html/index.html

# Restart Nginx to be safe
sudo systemctl restart nginx
```

Visit `http://<EC2-PUBLIC-IP>` — the custom page with Name, College, Branch, Email, and Date should now load.

---

## 4. Bonus: Shell Script to Restart Nginx

Save as `restart_nginx.sh` (included in this repo):

```bash
#!/bin/bash
echo "Restarting Nginx service..."
sudo systemctl restart nginx
sudo systemctl status nginx --no-pager
echo "Done."
```

Make it executable and run it:
```bash
chmod +x restart_nginx.sh
./restart_nginx.sh
```

---

## 5. Repository Contents

| File | Purpose |
|------|---------|
| `index.html` | The website deployed on the EC2 instance |
| `README.md` | This file — setup steps and commands |
| `restart_nginx.sh` | Bonus shell script to restart Nginx |
| `documentation.pdf` | Full write-up: services used, commands, problems faced, learnings |

---

## 6. Commands Quick Reference

| Purpose | Command |
|---------|---------|
| Update packages | `sudo apt update && sudo apt upgrade -y` |
| Install Nginx | `sudo apt install nginx -y` |
| Start Nginx | `sudo systemctl start nginx` |
| Stop Nginx | `sudo systemctl stop nginx` |
| Restart Nginx | `sudo systemctl restart nginx` |
| Nginx status | `sudo systemctl status nginx` |
| Disk usage | `df -h` |
| Memory usage | `free -h` |
| Running processes | `top` / `ps aux` |
| Copy file to server | `scp -i key.pem file.html ubuntu@<IP>:/home/ubuntu/` |
