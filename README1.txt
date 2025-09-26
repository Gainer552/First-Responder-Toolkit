First Responder Kit

Overview
The First Responder Kit is a lightweight Bash script (first_responder_kit.sh) designed to assist system administrators and security professionals in collecting critical system information during an incident response. It provides a quick snapshot of system state and activity for triage and forensic purposes.

Features
The script collects and displays the following information:
- System Information: Kernel version, architecture, and OS details.
- Running Processes: Full list of active processes.
- Network Connections: Listening and established TCP/UDP sockets.
- User Sessions: Currently logged-in users and recent login history.
- Kernel Modules: Loaded modules and their details.
- Shell History Files: Recent command history for root and user accounts.
- Services and Startup Scripts: Enabled system services and legacy init scripts.

Usage
1. Download the script: wget <your-source>/first_responder_kit.sh
   chmod +x first_responder_kit.sh

2. Run the script with root or elevated privileges for maximum data collection:
   sudo ./first_responder_kit.sh

3. The output will be printed directly to the terminal in clearly separated sections.

Requirements
- Bash shell.
- Standard Linux utilities: uname, ps, ss or netstat, who, last, lsmod, systemctl (optional)

Legal Disclaimer
This script is provided "AS IS" without warranty of any kind. Use at your own risk. The authors and contributors are not responsible for any misuse, damage, or legal consequences arising from the use of this tool. Ensure you have proper authorization before running this script on any system.

By using the First Responder Kit, you agree to these terms and acknowledge that you are solely responsible for how it is used.
