Windows IT Support Diagnostic Toolkit

Project Overview

Windows IT Support Diagnostic Toolkit is a PowerShell-based tool designed to perform basic system and network diagnostics on Windows computers.

The toolkit collects system information, checks disk space, displays network configuration, tests connectivity, and generates an automated diagnostic report.

Features

System Information: Collects computer name, username, Windows version, RAM, and processor details.

Disk Space Check: Displays total, used, and available disk space.

Network Diagnostics: Retrieves IPv4 address, default gateway, and DNS server information.

Connectivity Test: Tests connectivity to the local gateway, an external IP address, and a domain name.

Automated Reporting: Combines diagnostic results into a timestamped TXT report.

Health Summary: Provides basic disk space and internet connectivity status.

Technologies Used

Windows PowerShell

Windows 11

Windows Management Instrumentation (WMI/CIM)

Git and GitHub

Project Structure

Windows-IT-Diagnostic-Toolkit/
│
├── Scripts/
│   ├── SystemInfo.ps1
│   ├── DiskCheck.ps1
│   ├── NetworkDiagnostics.ps1
│   ├── ConnectivityTest.ps1
│   └── GenerateReport.ps1
│
├── Reports/
├── Screenshots/
└── README.md

How to Run

Download or clone the repository.

Open PowerShell in the project directory.

Run the diagnostic report generator:

powershell -ExecutionPolicy Bypass -File .\Scripts\GenerateReport.ps1

Open the Reports folder to view the generated diagnostic report.

Project Limitations

This toolkit performs basic diagnostic checks and does not replace advanced troubleshooting or professional system monitoring tools.