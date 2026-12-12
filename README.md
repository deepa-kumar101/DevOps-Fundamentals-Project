# DevOps Fundamentals Project
AWS Ubuntu Apache Deployment and Git Implementation
AWS Ubuntu Apache Deployment and Git Implementation
# Cloud-Based Linux Server Deployment with GitHub Version Control and Automation

**Student Name:** Deepak  
**Repository:** [DevOps-Fundamentals-Project](https://github.com)  

---

## 1. Project Overview
This project demonstrates end-to-end DevOps fundamentals by provisioning a cloud-based Ubuntu Linux server on AWS, hosting a static web application using Apache Web Server, managing source code through Git and GitHub branching workflows, automating system administration tasks with Bash scripts, and analyzing Linux system logs for security and troubleshooting.

---

## 2. AWS Architecture
The infrastructure is hosted on **Amazon Web Services (AWS)** inside a custom Virtual Private Cloud (VPC):
* **VPC (`my-vpc-01`):** Isolated cloud network hosting public subnets (`my-subnet-01`, `my-subnet-02`).
* **Internet Gateway (`my-internet-gateway`):** Attached to `my-vpc-01` and linked via `my-route table` (`0.0.0.0/0`) to enable external internet traffic.
* **EC2 Instance:** Ubuntu Server virtual machine deployed in a public subnet with an assigned Public IPv4 address.
* **Security Group (Firewall):** Configured with inbound rules allowing **SSH (Port 22)** for administration and **HTTP (Port 80)** for public web access.
* **Web Server:** Apache2 serving `index.html` from `/var/www/html/`.

---

## 3. Installation Steps
1. **Provision AWS Infrastructure:** Create the VPC, public subnets, Internet Gateway, route table, and launch an Ubuntu EC2 instance with HTTP (80) and SSH (22) open.
2. **Connect to EC2 Instance:** Access the server via SSH / EC2 Instance Connect.
3. **Install Apache Web Server:**
   ```bash
   sudo apt update
   sudo apt install apache2 -y
   sudo systemctl start apache2
   sudo systemctl enable apache2
   ```
4. **Deploy Webpage:** Create `/var/www/html/index.html` containing the project title, student name, batch code, current date, and `"Hosted on AWS Ubuntu Server"` banner.
5. **Configure Git & GitHub:** Initialize a local Git repository, create a feature branch, merge changes into `main`, and push the project to GitHub using a Personal Access Token (PAT).
6. **Create & Run Automation Scripts:** Write executable Bash scripts (`health-check.sh`, `apache-monitor.sh`, `backup.sh`) inside `scripts/`.
7. **Generate Log Report:** Extract failed logins, SSH activity, system errors, and warnings into `log-report.txt`.

---

## 4. Commands Used

### Server & Apache Management
* `sudo apt update && sudo apt install apache2 -y` — Update packages and install Apache2.
* `sudo systemctl status apache2` / `sudo systemctl restart apache2` — Check and restart the web server.
* `sudo systemctl stop nginx && sudo systemctl disable nginx` — Resolve port 80 conflict with Nginx.

### Git & GitHub Workflow
* `git init -b main` — Initialize local Git repository on `main`.
* `git checkout -b feature/update-readme` — Create and switch to a feature branch.
* `git add . && git commit -m "<message>"` — Stage and commit project files.
* `git merge feature/update-readme` — Merge feature branch changes into `main`.
* `git remote add origin <repo-url>` & `git push -u origin main` — Connect and push code to GitHub.

### Bash Automation & Log Analysis
* `chmod +x scripts/*.sh` — Grant execute permissions to Bash scripts.
* `top`, `free -h`, `df -h`, `who`, `ps`, `uptime -p` — Collect server health metrics.
* `tar -czf ~/Backup/website-backup-<timestamp>.tar.gz -C /var/www/html .` — Create compressed website backups.
* `grep` on `/var/log/auth.log` & `journalctl -p err / warning` — Audit SSH logins, failed attempts, errors, and warnings.

---

## 5. Folder Structure
```text
DevOps-Fundamentals-Project/
├── README.md                  # Complete project documentation
├── index.html                 # Deployed webpage hosted on Apache
├── health-check.sh            # Script 1: CPU, memory, disk, users, processes & uptime
├── apache-monitor.sh          # Script 2: Apache service check & auto-restart
├── backup.sh                  # Script 3: Timestamped compressed website backup
├── log-report.txt             # System & SSH log monitoring report
├── screenshots/
│   ├── aws-setup.png          # AWS VPC, Subnet, IGW & EC2 setup proof
│   ├── website.png            # Live website accessible via EC2 Public IP
│   └── github.png             # GitHub repository, branches & commits proof
└── documentation/
    └── Project_Report.pdf     # Complete project report PDF
```

---

## 6. Challenges Faced
* **Port 80 Conflict Between Nginx and Apache:** Both web servers were present on the instance, preventing Apache from serving the updated page properly. Resolved by stopping and disabling `nginx` (`sudo systemctl stop nginx && sudo systemctl disable nginx`) and restarting `apache2`.
* **Browser Caching & HTTPS Redirect:** Accessing the EC2 Public IP initially showed a cached blank page or attempted `https://`. Resolved by explicitly using `http://<EC2-PUBLIC-IP>` and performing a hard refresh (`Ctrl + Shift + R`).
* **Git Remote URL Truncation & Authentication:** Pasting long repository URLs in the browser terminal truncated the path, and GitHub rejected standard passwords. Resolved by setting the remote URL cleanly via shell variables and authenticating with a GitHub Personal Access Token (PAT).

---

## 7. Learning Outcomes
* Gained hands-on experience designing and configuring AWS networking components (VPC, Subnets, Internet Gateway, Route Tables, Security Groups) and launching Ubuntu EC2 instances.
* Learned how to install, configure, and troubleshoot Apache Web Server on Linux.
* Mastered core Git version control workflows, including branching, merging, and remote repository synchronization on GitHub.
* Developed practical Bash shell scripts to automate health monitoring, service self-healing, and timestamped backups.
* Built foundational Linux troubleshooting skills by inspecting `/var/log/auth.log` and `journalctl` logs for security and system diagnostics.
# Cloud-Based Linux Server Deployment with GitHub Version Control and Automation

**Student Name:** Deepak  
**Repository:** [DevOps-Fundamentals-Project](https://github.com)  

---

## 1. Project Overview
This project demonstrates end-to-end DevOps fundamentals by provisioning a cloud-based Ubuntu Linux server on AWS, hosting a static web application using Apache Web Server, managing source code through Git and GitHub branching workflows, automating system administration tasks with Bash scripts, and analyzing Linux system logs for security and troubleshooting.

---

## 2. AWS Architecture
The infrastructure is hosted on **Amazon Web Services (AWS)** inside a custom Virtual Private Cloud (VPC):
* **VPC (`my-vpc-01`):** Isolated cloud network hosting public subnets (`my-subnet-01`, `my-subnet-02`).
* **Internet Gateway (`my-internet-gateway`):** Attached to `my-vpc-01` and linked via `my-route table` (`0.0.0.0/0`) to enable external internet traffic.
* **EC2 Instance:** Ubuntu Server virtual machine deployed in a public subnet with an assigned Public IPv4 address.
* **Security Group (Firewall):** Configured with inbound rules allowing **SSH (Port 22)** for administration and **HTTP (Port 80)** for public web access.
* **Web Server:** Apache2 serving `index.html` from `/var/www/html/`.

---

## 3. Installation Steps
1. **Provision AWS Infrastructure:** Create the VPC, public subnets, Internet Gateway, route table, and launch an Ubuntu EC2 instance with HTTP (80) and SSH (22) open.
2. **Connect to EC2 Instance:** Access the server via SSH / EC2 Instance Connect.
3. **Install Apache Web Server:**
   ```bash
   sudo apt update
   sudo apt install apache2 -y
   sudo systemctl start apache2
   sudo systemctl enable apache2
   ```
4. **Deploy Webpage:** Create `/var/www/html/index.html` containing the project title, student name, batch code, current date, and `"Hosted on AWS Ubuntu Server"` banner.
5. **Configure Git & GitHub:** Initialize a local Git repository, create a feature branch, merge changes into `main`, and push the project to GitHub using a Personal Access Token (PAT).
6. **Create & Run Automation Scripts:** Write executable Bash scripts (`health-check.sh`, `apache-monitor.sh`, `backup.sh`) inside `scripts/`.
7. **Generate Log Report:** Extract failed logins, SSH activity, system errors, and warnings into `log-report.txt`.

---

## 4. Commands Used

### Server & Apache Management
* `sudo apt update && sudo apt install apache2 -y` — Update packages and install Apache2.
* `sudo systemctl status apache2` / `sudo systemctl restart apache2` — Check and restart the web server.
* `sudo systemctl stop nginx && sudo systemctl disable nginx` — Resolve port 80 conflict with Nginx.

### Git & GitHub Workflow
* `git init -b main` — Initialize local Git repository on `main`.
* `git checkout -b feature/update-readme` — Create and switch to a feature branch.
* `git add . && git commit -m "<message>"` — Stage and commit project files.
* `git merge feature/update-readme` — Merge feature branch changes into `main`.
* `git remote add origin <repo-url>` & `git push -u origin main` — Connect and push code to GitHub.

### Bash Automation & Log Analysis
* `chmod +x scripts/*.sh` — Grant execute permissions to Bash scripts.
* `top`, `free -h`, `df -h`, `who`, `ps`, `uptime -p` — Collect server health metrics.
* `tar -czf ~/Backup/website-backup-<timestamp>.tar.gz -C /var/www/html .` — Create compressed website backups.
* `grep` on `/var/log/auth.log` & `journalctl -p err / warning` — Audit SSH logins, failed attempts, errors, and warnings.

---

## 5. Folder Structure
```text
DevOps-Fundamentals-Project/
├── README.md                  # Complete project documentation
├── index.html                 # Deployed webpage hosted on Apache
├── health-check.sh            # Script 1: CPU, memory, disk, users, processes & uptime
├── apache-monitor.sh          # Script 2: Apache service check & auto-restart
├── backup.sh                  # Script 3: Timestamped compressed website backup
├── log-report.txt             # System & SSH log monitoring report
├── screenshots/
│   ├── aws-setup.png          # AWS VPC, Subnet, IGW & EC2 setup proof
│   ├── website.png            # Live website accessible via EC2 Public IP
│   └── github.png             # GitHub repository, branches & commits proof
└── documentation/
    └── Project_Report.pdf     # Complete project report PDF
```

---

## 6. Challenges Faced
* **Port 80 Conflict Between Nginx and Apache:** Both web servers were present on the instance, preventing Apache from serving the updated page properly. Resolved by stopping and disabling `nginx` (`sudo systemctl stop nginx && sudo systemctl disable nginx`) and restarting `apache2`.
* **Browser Caching & HTTPS Redirect:** Accessing the EC2 Public IP initially showed a cached blank page or attempted `https://`. Resolved by explicitly using `http://<EC2-PUBLIC-IP>` and performing a hard refresh (`Ctrl + Shift + R`).
* **Git Remote URL Truncation & Authentication:** Pasting long repository URLs in the browser terminal truncated the path, and GitHub rejected standard passwords. Resolved by setting the remote URL cleanly via shell variables and authenticating with a GitHub Personal Access Token (PAT).

---

## 7. Learning Outcomes
* Gained hands-on experience designing and configuring AWS networking components (VPC, Subnets, Internet Gateway, Route Tables, Security Groups) and launching Ubuntu EC2 instances.
* Learned how to install, configure, and troubleshoot Apache Web Server on Linux.
* Mastered core Git version control workflows, including branching, merging, and remote repository synchronization on GitHub.
* Developed practical Bash shell scripts to automate health monitoring, service self-healing, and timestamped backups.
* Built foundational Linux troubleshooting skills by inspecting `/var/log/auth.log` and `journalctl` logs for security and system diagnostics.
