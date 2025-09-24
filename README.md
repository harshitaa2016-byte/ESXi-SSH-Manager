# ESXi Host SSH Enabler & Maintenance Mode Manager

This PowerShell script automates the management of ESXi hosts by enabling SSH services and ensuring hosts exit maintenance mode using **VMware PowerCLI**.

---

## 🔧 Features

- Connects securely to one or more ESXi hosts using stored credentials
- Ignores certificate warnings for seamless connectivity
- Checks if each ESXi host is in maintenance mode and attempts to exit it
- Enables SSH service on the ESXi hosts if not already running
- Provides clear console feedback with color-coded messages
- Handles connection errors gracefully

---

## 🧰 Prerequisites

- PowerShell 5.1 or PowerShell Core
- [VMware PowerCLI](https://developer.vmware.com/powercli) installed

---

## 📦 Setup Instructions

### Install VMware PowerCLI

```powershell
Install-Module -Name VMware.PowerCLI -Scope CurrentUser
Export ESXi Root Credentials Securely
Run once to export root user password securely:

powershell
Copy code
Get-Credential -UserName root -Message "Enter ESXi root password" | Export-Clixml -Path "C:\secure\esxi-root.xml"
Define ESXi Hosts
Edit the script to include your ESXi hostnames/IPs in the $esxiHosts array.

🗂 Project Structure
pgsql
Copy code
esxi-ssh-manager/
├── esxi_ssh_manager.ps1      # Main PowerShell script
├── README.md
└── secure/
    └── esxi-root.xml        # Encrypted root credentials file (keep private)
▶️ How to Run
Update the $esxiHosts list and credential file path in the script.

Open PowerShell as Administrator.

Navigate to the script directory.

Execute:

.\esxi_ssh_manager.ps1
Copy code
.\esxi_ssh_enable.ps1
