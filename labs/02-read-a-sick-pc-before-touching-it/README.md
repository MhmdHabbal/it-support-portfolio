# Lab 2: Read a sick PC before touching it

Home lab, simulated company (Cedar Trading)  

**Date:** 23 December 2026  
**Skills:** Event Viewer, services, Reliability Monitor, PowerShell

## The problem
The user said: "My computer does weird things sometimes." They couldn't say more.  
With no clear symptom, I can't fix anything yet. First I collect facts, without changing anything.

## What I checked
Task Manager first: what's happening right now.  
Reliability Monitor: when trouble started, and what was installed.  
Event Viewer: the details behind those dates. I filtered the System log for errors.  
Update history: whether any updates failed.  
The script: all the basic facts in one place, saved to a file.  
Why that order? It goes from now, to when, to why.

## The cause
The PC was healthy. The high CPU was Defender scanning after updates.  
Every error was from the night Windows was set up, or was harmless.  
The real fault was the one I planted for testing: a stopped Print Spooler.

## What I did
1. Opened the seven tools: Task Manager, Reliability Monitor (`perfmon /rel`), Event Viewer (`eventvwr.msc`), Services (`services.msc`), Device Manager (`devmgmt.msc`), Disk Management (`diskmgmt.msc`) and System Information (`msinfo32`).  
2. Ran the script as a "before".  
3. Stopped the Spooler, ran the script again and saw it listed.  
4. Started the Spooler.  
5. Ran the script a third time to check it was gone.  

I used the read-only script [`Get-PCFacts.ps1`](../../scripts/Get-PCFacts.ps1) from my study plan. It only collects facts and changes nothing.

Problems on the way are in my real tickets:
- [PC01's time zone was wrong](../../real-tickets/wrong-time-zone/README.md)
- [The script was saved as a text file](../../real-tickets/script-saved-as-txt/README.md)

## Proof

### What the tools showed

![Task Manager busy](screenshots/task-manager-busy.png)  
CPU at 100%, mostly Microsoft Defender (58%) scanning after a new definition update, then SysMain, Software Protection and Windows Update. Memory was at 37%, so the CPU was the only resource under pressure, and every process was a normal Windows one.  

![Reliability Monitor](screenshots/reliability-monitor.png)  
The stability score has stayed close to 10 since PC01 was installed on 20 December. The only failure was on that day. Today shows 13 successful updates installed overnight, which explains why the CPU was busy.  

![Problem details](screenshots/problem-details.png)  
The one failure: the built-in Office app (Microsoft Office Hub, a 2019 version), running inside WWAHost.exe, stopped responding during first setup and was closed. It happened once, so no action was needed.  

![System log errors](screenshots/system-errors.png)  
The System log filtered to Critical and Error. All errors are from the night PC01 was set up, and none since. The main ones are Secure Boot key warnings that VirtualBox can't accept (TPM-WMI 1801), slow-starting background programs (DistributedCOM 10010) and services that failed during one restart (Service Control Manager).  

![Update history](screenshots/update-history.png)  
Every update installed except KB5020683, error 0x800f0984. That update is only for the Windows setup screens, and setup had already finished, so it doesn't apply.  

![Today's error](screenshots/today-error.png)  
The newest error, from today: a Windows Update logging session (RUXIMLog) failed to start with 0xC0000035, which means one with the same name was already running. Nothing stopped working.

### The planted fault

![Script before](screenshots/script-output-before.png)  
The script's first run: PC01's model, Windows version, last boot, memory and free disk space. The only automatic services not running were three that start only when needed (edgeupdate, MapsBroker, sppsvc), and there were no System errors in the last 24 hours.  

![Spooler stopped](screenshots/spooler-stopped.png)  
The fault I made on purpose: the Print Spooler's startup type is Automatic, but its status is Stopped.  

![Script finds the fault](screenshots/script-output-spooler.png)  
Running the script again lists the Spooler as an automatic service that isn't running, so it found the fault without me opening Services.  

![Script after the fix](screenshots/script-output-after.png)  
After I started the Print Spooler and ran the script again, the Spooler is gone from the list.

## Questions I can answer
### Which tool did you open first, and why that one?
The first tool I opened was Task Manager, to see live which program or service is using the most resources at the moment. The CPU was at 100%, with Microsoft Defender using 58% of it. That happens a lot right after Windows starts and installs updates. PC01 also has only 2 processors on a laptop with 2 cores and 4 threads, so a Defender scan fills them easily.

### What did one event you looked up mean?
Event Viewer showed a Windows Update error, and Update history showed which update failed: KB5020683, with error 0x800f0984.  
I looked it up. It is a small update that only works during Windows setup, on the first screens where Windows offers an upgrade to Windows 11.  
PC01 had already finished setup when Windows tried to install it, so the update had nothing to apply to. Every other update installed successfully, so I left it alone. It doesn't need fixing.

## What I learned
- Errors in Event Viewer don't always mean something is broken.
- Several tools pointing the same way is stronger proof than one.
- Deciding that no fix is needed is part of the job.
- Collect facts before I change anything.
- At a real company I would ask the user what they saw and when it started, before opening any tools.
- I would run the script remotely through a management tool, and ask the user's permission before taking control of their screen.
- I would save the script's output with the ticket, so the next technician can compare "before" and "after".
