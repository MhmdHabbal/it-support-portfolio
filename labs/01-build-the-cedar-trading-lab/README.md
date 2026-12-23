# Lab 1: Build the Cedar Trading lab

Home lab, simulated company (Cedar Trading)  

**Date:** 21 December 2026  
**Skills:** Virtualization, Windows install, documentation

## The problem
Cedar Trading is a company of 25 people.
They asked for a test network, to try changes safely before touching the real one.
They needed one server and one staff PC, documented well enough that another technician could rebuild them.

## What I checked
My PC: 16 GB memory, an i7-5500U with 2 cores and 4 threads, an SSD, and about 487 GB free on C:.  
DC01 (server): 4 GB memory, 1 processor and a 60 GB disk.  
PC01 (staff PC): 4 GB memory, 2 processors and a 60 GB disk.  
Both machines had enough to run, and my PC still had enough left to run itself at the same time.

## The cause
Nothing was broken.  
Everything was tested on virtual machines, because a mistake on a real server can stop 25 people from working.

## What I did
1. Created CedarNet, a NAT network: 10.10.10.0/24, gateway 10.10.10.1, with addresses handed out automatically.  
2. Installed DC01 with Windows Server 2022, named it, gave it the fixed address 10.10.10.10, and updated it.  
3. Installed PC01 with Windows 10 Pro. It got 10.10.10.4 automatically. I also made the local account `localadmin`.  
4. Took a snapshot of each machine once it was working and fully updated.  
5. Turned on Remote Desktop and added a forwarding rule, so my PC reaches DC01 through 127.0.0.1:3390.  
6. Drew the network diagram on app.diagrams.net.  

Problems on the way are in my real tickets:  
- [DC01 kept freezing](../../real-tickets/dc01-freezing/README.md)  
- [Defender blocked Git](../../real-tickets/defender-blocked-git/README.md)
- [Remote Desktop wasn't listening](../../real-tickets/remote-desktop-not-listening/README.md)

## Proof
![Network diagram](screenshots/network-diagram.png)  
The network diagram. My PC connects to the home router and the internet.  
Inside it, VirtualBox runs CedarNet (10.10.10.0/24), where DC01 and PC01 reach the internet through the VirtualBox gateway (10.10.10.1).

![CedarNet](screenshots/cedarnet.jpg)  
VirtualBox's Network Manager shows the CedarNet NAT network on 10.10.10.0/24 with DHCP turned on.  
Below it is the RDP-DC01 forwarding rule, which sends 127.0.0.1 port 3390 on my PC to DC01 on port 3389 for Remote Desktop.

![DC01 fixed address](screenshots/dc01-fixed-address.png)  
DC01's network settings. The address is set by hand to 10.10.10.10, with mask 255.255.255.0 and gateway 10.10.10.1, so it never changes. DNS points to 1.1.1.1 for now.

![Ping from PC01](screenshots/ping.png)  
PC01 pings DC01 at 10.10.10.10 and gets 4 replies with no loss, so both machines are on CedarNet and can reach each other.

![PC01 edition](screenshots/pc01-edition.jpg)  
Choosing Windows 10 Pro while installing PC01. Pro is needed because Home can't join a domain, which PC01 will do in a later lab.

## Questions I can answer
### Why does the server have a fixed address and the PC doesn't?
The server needs a fixed address so all the staff PCs can always reach it. A PC can get its address automatically, because nobody needs to connect to the staff PCs at a fixed address.

### What does a NAT network do, and why not use plain NAT?
A NAT network is a private network that connects several PCs and servers to each other, so they can talk privately and still reach the internet, without being exposed to the public network.
With plain NAT, each machine sits on its own private network, and only the internet and VirtualBox are on the other side, so DC01 and PC01 wouldn't see each other.

## What I learned
- How to set up a private network.  
- How to set up a Remote Desktop session.  
- A server needs a fixed address so other machines can always find it. A staff PC can get its address automatically.  
- The host can make a virtual machine slow. The freezing came from the Windows hypervisor, not from DC01.  
- A ping only proves the machine answers. It doesn't prove a service on it works, which I saw with Remote Desktop.  
- Logs often give the answer faster than trying random fixes.  
- At a real company I would use licensed Windows, real backups stored somewhere else, and probably a second server, so one failure doesn't stop everyone.
