# Real ticket: the server kept freezing

This wasn't an exercise. It happened while I was building the lab.

**Date:** 20 December 2026  
**Machine:** DC01, a Windows Server 2022 virtual machine in VirtualBox 7.2.22  
**Host:** Windows 10 laptop, Intel i7-5500U, 16 GB RAM, SSD

## The problem

DC01 kept freezing while I was setting it up. The screen stopped responding, sometimes for minutes. VirtualBox showed a green turtle icon at the bottom of the machine's window.

## What I checked

1. **The VirtualBox log** (`VBox.log`, in the machine's `Logs` folder), with help from an AI assistant to read it. Two lines explained the problem:

```text
HM: HMR3Init: Attempting fall back to NEM: VT-x is not available
NEM: NEMR3Init: Snail execution mode is active!
```

2. **What was using VT-x.** VT-x is the processor feature that lets virtual machines run at close to full speed. The laptop supports it, so something else had to be using it.

## The cause

The Windows hypervisor was running on my laptop. It is a Windows layer used by features such as WSL 2, and it takes control of VT-x before VirtualBox starts. VirtualBox then had to run through the Windows hypervisor in a much slower mode, which it marks with the turtle.

## What I did

1. Opened Command Prompt as administrator on the laptop and ran:

```text
bcdedit /set hypervisorlaunchtype off
```

2. Restarted the laptop. The hypervisor loads when Windows starts, so the change does nothing until then.

WSL 2 doesn't work while this is off. To undo it, run the same command with `auto` and restart.

## Proof

- The turtle icon is gone.
- The log now shows VirtualBox using VT-x directly:

```text
HM: HMR3Init: VT-x w/ nested paging and unrestricted guest execution hw support
```

- DC01 has not frozen since.

## What I learned

- A slow virtual machine isn't always short of memory or processor. The host can be the problem.
- The log gave the answer faster than changing settings and hoping.
- Before turning a Windows feature off, find out what else depends on it and how to turn it back on.
