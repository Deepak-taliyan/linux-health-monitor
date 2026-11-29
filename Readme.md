# Linux Health Monitoring and Email Alerting System

## 📌 Project Overview

This project is a Linux-based resource monitoring system developed using Bash scripting. It monitors CPU, RAM, and disk usage and automatically sends email alerts when resource utilization exceeds a predefined threshold.

It also sends a recovery notification when resource usage returns to its normal state.

The main goal of this project is to monitor Linux system health and provide email notifications about resource utilization.

## 🚀 Features

- **CPU Monitoring:** Monitors CPU utilization and sends an email alert when usage exceeds 50%.
- **RAM Monitoring:** Monitors memory utilization and sends an email alert when usage exceeds 50%.
- **Disk Monitoring:** Monitors disk utilization and sends an email alert when usage exceeds 50%.
- **Email Notifications:** Sends email alerts using MSMTP.
- **Recovery Notifications:** Sends another email when CPU, RAM, or disk usage returns to normal.
- **Bash Automation:** Uses Bash scripts to automate resource monitoring.

## 🛠️ Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- MSMTP (Email Notifications)
- Git and GitHub
- Linux System Monitoring Commands

## 📂 Project Structure

```text
linux-resource-monitoring/
│
├── scripts/
│   ├── cpu-monitor.sh
│   ├── memory-monitor.sh
│   └── disk-monitor.sh
│
├── screenshots/
│   ├── cpu-alert.png
│   ├── memory-alert.png
│   ├── disk-alert.png
│   └── recovery-alert.png
│
├── README.md

```

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/Deepak-taliyan/linux-health-monitor.git ``

### 2. Navigate to the Project Directory

```bash
cd linux-health-monitor
```

### 3. Install Required Packages

```bash
sudo apt update
sudo apt install sysstat msmtp -y
```

### 4. Configure Email Notifications

Configure MSMTP with your SMTP provider and email credentials.
1. vim .msmtprc
## then configure this  


### 3. Add the Following Configuration

```bash
defaults
auth on
tls on
tls_starttls on
tls_trust_file /etc/ssl/certs/ca-certificates.crt
logfile ~/.msmtp.log

account gmail
host smtp.gmail.com
port 587
from your-email@gmail.com
user your-email@gmail.com
password YOUR_GMAIL_APP_PASSWORD

account default : gmail
```

**Note:**
- Replace `your-email@gmail.com` with your Gmail address.
- Replace `YOUR_GMAIL_APP_PASSWORD` with your Gmail App Password.
- Enable 2-Step Verification on your Google account to generate an App Password.
- Never use your regular Gmail password.

 

# then add destination mail into your scripts
add your email into scripts where you want to send alert 



### 5. Give Execute Permissions

```bash
chmod +x scripts/*.sh
```

## ▶️ How to Run

Run each monitoring script separately:

### CPU Monitoring

```bash
./scripts/cpu-monitor.sh
```

### RAM Monitoring

```bash
./scripts/ram-monitor.sh
```

### Disk Monitoring

```bash
./scripts/disk-monitor.sh
```

## 📸 Project Screenshots

### CPU Monitoring Alert

![CPU Alert](screenshots/cpu-monitor.jpeg)

### RAM Monitoring Alert

![RAM Alert](screenshots/ram-monitor.jpeg)

### Disk Monitoring Alert

![Disk Alert](screenshots/disk-monitor.jpeg)



## 📊 Alert Configuration

| Resource | Alert Condition |
|---|---|
| CPU | Usage greater than 50% |
| RAM | Usage greater than 50% |
| Disk | Usage greater than 50% |

When resource utilization returns to normal, the script sends a recovery notification.

## 🎯 Learning Outcomes

Through this project, I practiced:

- Linux system resource monitoring.
- Bash scripting and conditional statements.
- CPU, memory, and disk utilization monitoring.
- Email notifications using MSMTP.
- Automating system administration tasks.
- Version control using Git and GitHub.

## 👨‍💻 Author

**Deepak-taliyan**

GitHub: https://github.com/Deepak-taliyan

---

If you find this project useful, feel free to explore the repository!
