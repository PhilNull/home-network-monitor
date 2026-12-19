# Home Network Monitor

An automated network discovery and monitoring tool built using Bash, PowerShell, Nmap, and Windows Subsystem for Linux (WSL2).

## Project Overview

This project was developed as a hands-on exercise in network administration, cybersecurity, Linux scripting, and cross-platform automation.

The tool performs scheduled network discovery and port scanning, generates timestamped reports, and maintains execution logs for troubleshooting and historical review.

## Features

- Automated host discovery
- TCP port scanning
- Service and version identification
- Timestamped network scan reports
- Persistent execution logging
- Configurable target network
- Portable project directory paths
- Error handling and exit codes
- Windows Task Scheduler integration
- Local configuration and report privacy through Git ignore rules

## Technologies Used

| Technology | Purpose |
|---|---|
| Bash | Network scanning and report generation |
| PowerShell | Windows-to-Linux integration |
| Nmap | Host, port, and service discovery |
| Ubuntu 24.04 | Linux operating environment |
| WSL2 | Linux integration with Windows |
| Windows Task Scheduler | Scheduled execution |
| Git | Version control |
| GitHub | Repository hosting and documentation |

## Project Structure

    Network-Monitor/
    ├── network_scan.sh
    ├── run_scan.ps1
    ├── config.example.sh
    ├── config.sh           # Local only
    ├── .gitignore
    ├── README.md
    ├── Reports/            # Local only
    └── Logs/               # Local only

## Prerequisites

- Windows 10 or Windows 11 with WSL2
- Ubuntu 24.04
- Nmap
- Windows PowerShell
- Git

The Bash scanner can also be executed directly in a compatible Linux environment with Nmap installed.

## Installation

Clone the repository and navigate into the project directory.

Install Nmap in Ubuntu:

    sudo apt update
    sudo apt install nmap

Create a local configuration file:

    cp config.example.sh config.sh

Edit config.sh and specify a network you own or have explicit authorization to scan.

## Usage

### Linux

    bash network_scan.sh

### Windows PowerShell

    powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\run_scan.ps1"

The PowerShell launcher uses WSL2 to execute the Bash scanning script.

## Automated Scheduling

The PowerShell launcher can be configured through Windows Task Scheduler to perform weekly network scans.

Recommended configuration:

- Weekly execution
- Run under the Windows account associated with the WSL distribution
- Run missed tasks when the computer becomes available
- Prevent overlapping task instances
- Run without elevated privileges

The development environment was configured to execute every Sunday at 7 PM while the user is logged in.

## Reports and Logging

Each execution generates a separate timestamped report containing:

- Scan date and time
- Target network
- Host discovery results
- TCP port and service discovery results
- Scan completion time

Execution logs record the success or failure of individual scanning stages.
A simulated example report is available in
[Examples/sample_report.txt](Examples/sample_report.txt).

## Security and Privacy

Local network configurations, generated reports, and execution logs are excluded from version control.

This tool is intended for authorized network administration, educational purposes, and personal network monitoring.

Only scan networks that you own or have explicit permission to assess.

## Known Limitations

- WSL2 networking may limit Layer 2 visibility and MAC address discovery.
- Firewalls and device configurations may prevent host discovery.
- Port scanning is limited to the 20 most common TCP ports.
- Service identification does not constitute vulnerability assessment.
- The tool does not provide real-time monitoring or intrusion detection.

## Future Improvements

- Compare historical scan results
- Detect newly discovered devices
- Identify changes in open ports
- Generate CSV and JSON reports
- Implement configurable scan profiles
- Add automated notifications
- Develop a Python-based reporting dashboard

## Skills Demonstrated

- Linux command-line administration
- Bash scripting
- PowerShell scripting
- TCP/IP networking
- Network reconnaissance
- Port and service identification
- Cross-platform automation
- Error handling and troubleshooting
- Version control
- Technical documentation
- Security-conscious development

## Author

Phillip Null

CompTIA A+ Certified | Cybersecurity and Information Assurance Student