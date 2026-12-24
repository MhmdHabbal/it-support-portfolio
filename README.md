# Mohammad Habbal

**IT Support Portfolio** | Lebanon

I'm a self-taught IT support technician. This repository documents my home lab: a simulated 25-person company, **Cedar Trading**. I write up every lab as a support ticket: the problem, what I checked, the cause, the fix and the proof.

**Contact:** mhmdhabbal2001@gmail.com

## How I work
I follow a guided study plan. I do each lab once with the steps, then again from memory, and I write the ticket in my own words. Scripts started from the plan's examples, and each ticket says what I changed.

## All labs
Ticked labs are finished. The others are still in progress.

- [x] [Lab 1: Build the Cedar Trading lab](labs/01-build-the-cedar-trading-lab/README.md) (Virtualization, Windows install, documentation)
- [x] [Lab 2: Read a sick PC before touching it](labs/02-read-a-sick-pc-before-touching-it/README.md) (Event Viewer, services, Reliability Monitor, PowerShell)
- [ ] [Lab 3: "My computer is so slow"](labs/03-my-computer-is-so-slow/README.md) (Performance, startup apps, disk space)
- [ ] [Lab 4: The PC that won't start](labs/04-the-pc-that-won-t-start/README.md) (Boot process, recovery environment, bcdboot)
- [ ] [Lab 5: Drivers, disks and damaged Windows files](labs/05-drivers-disks-and-damaged-windows-files/README.md) (Device Manager, Disk Management, SFC, DISM)
- [ ] [Lab 6: Printers](labs/06-printers/README.md) (Print Spooler, ports, drivers)
- [ ] [Lab 7: Hardware on the bench](labs/07-hardware-on-the-bench/README.md) (Memory, storage, power, safe handling)
- [ ] [Lab 8: "There's no internet"](labs/08-there-s-no-internet/README.md) (TCP/IP, DNS, gateway, troubleshooting method)
- [ ] [Lab 9: Watch DHCP and DNS happen](labs/09-watch-dhcp-and-dns-happen/README.md) (Wireshark, DORA, TCP handshake)
- [ ] [Lab 10: Split an office with VLANs](labs/10-split-an-office-with-vlans/README.md) (Switching, VLANs, trunks, Cisco commands)
- [ ] [Lab 11: Let departments talk through a router](labs/11-let-departments-talk-through-a-router/README.md) (Routing, router-on-a-stick, DHCP, ACL)
- [ ] [Lab 12: Create the company domain](labs/12-create-the-company-domain/README.md) (Active Directory, DNS server)
- [ ] [Lab 13: Users, groups and a script that creates them](labs/13-users-groups-and-a-script-that-creates-them/README.md) (AD users, OUs, PowerShell)
- [ ] [Lab 14: Join PCs and hand out addresses](labs/14-join-pcs-and-hand-out-addresses/README.md) (Domain join, DHCP server)
- [ ] [Lab 15: Shared folders and "Access denied"](labs/15-shared-folders-and-access-denied/README.md) (SMB shares, NTFS permissions)
- [ ] [Lab 16: Control every PC with Group Policy](labs/16-control-every-pc-with-group-policy/README.md) (GPO, mapped drives, gpresult)
- [ ] [Lab 17: Locked out, again](labs/17-locked-out-again/README.md) (Account lockout, event 4740)
- [ ] [Lab 18: Let only the IT office reach the server](labs/18-let-only-the-it-office-reach-the-server/README.md) (Remote Desktop, firewall scope, admin accounts)
- [ ] [Lab 19: "The trust relationship failed"](labs/19-the-trust-relationship-failed/README.md) (Secure channel, time, DNS)
- [ ] [Lab 20: Bring back what was deleted](labs/20-bring-back-what-was-deleted/README.md) (Windows Server Backup, AD Recycle Bin)
- [ ] [Lab 21: Set up the company's Microsoft 365](labs/21-set-up-the-company-s-microsoft-365/README.md) (Tenant, users, licences, MFA)
- [ ] [Lab 22: Email problems](labs/22-email-problems/README.md) (Exchange, shared mailbox, message trace, Outlook)
- [ ] [Lab 23: Teams, OneDrive and SharePoint tickets](labs/23-teams-onedrive-and-sharepoint-tickets/README.md) (File sync, sharing, version history)
- [ ] [Lab 24: Manage PCs from the cloud with Intune](labs/24-manage-pcs-from-the-cloud-with-intune/README.md) (Intune, compliance, app deployment)
- [ ] [Lab 25: A leaver and a hacked account](labs/25-a-leaver-and-a-hacked-account/README.md) (Offboarding, incident response)
- [ ] [Lab 26: Run a real ticket system](labs/26-run-a-real-ticket-system/README.md) (GLPI, Linux, Docker, SLA)
- [ ] [Lab 27: Work in ServiceNow and Jira](labs/27-work-in-servicenow-and-jira/README.md) (ServiceNow, Jira Service Management, ITIL basics)
- [ ] [Lab 28: A firewall and a VPN for the branch office](labs/28-a-firewall-and-a-vpn-for-the-branch-office/README.md) (OPNsense, rules, WireGuard)
- [ ] [Lab 29: Harden the PCs and handle a phishing email](labs/29-harden-the-pcs-and-handle-a-phishing-email/README.md) (LAPS, patching, Defender, phishing)
- [ ] [Lab 30: Help a user who isn't in the room](labs/30-help-a-user-who-isn-t-in-the-room/README.md) (Quick Assist, remote support, identity checks)
- [ ] [Lab 31: Talk to users](labs/31-talk-to-users/README.md) (Communication, difficult calls, writing to users)
- [ ] [Lab 32: A morning health report](labs/32-a-morning-health-report/README.md) (PowerShell, scheduled task, monitoring)
- [ ] [Lab 33: On call: the alert nobody expected](labs/33-on-call-the-alert-nobody-expected/README.md) (On-call, severity, runbooks, handover)
- [ ] [Lab 34: Prepare a new PC from start to finish](labs/34-prepare-a-new-pc-from-start-to-finish/README.md) (PC deployment, onboarding, checklist)
- [ ] [Lab 35: Ticket week](labs/35-ticket-week/README.md) (Everything, under time pressure)

## Real tickets
Problems that really happened while I built the lab, and how I fixed them.

- [The server kept freezing](real-tickets/dc01-freezing/README.md)
- [Windows Defender blocked Git](real-tickets/defender-blocked-git/README.md)
- [Remote Desktop wasn't listening](real-tickets/remote-desktop-not-listening/README.md)
- [PC01's clock was 10 hours behind](real-tickets/wrong-time-zone/README.md)
- [PowerShell couldn't find my script](real-tickets/script-saved-as-txt/README.md)

## Also here
- `scripts/`: PowerShell I use in the labs. Files that start with `Break-` create faults on purpose and are for a lab only.
- `configs/`: configuration files, without passwords
- `runbooks/`: step-by-step procedures for incidents and maintenance
- `user-guides/`: short guides for staff who aren't technical, in English and Arabic
