# Real ticket: Remote Desktop couldn't reach the server

This wasn't an exercise. It happened while I was building the lab.  

**Date:** 20 December 2026  
**Server:** DC01, Windows Server 2022, 10.10.10.10  
**Tried from:** my laptop (through a VirtualBox port forwarding rule) and PC01 (on the same network as DC01)

## The problem

I couldn't open a Remote Desktop session to DC01. From my laptop, it stopped with "An internal error has occurred". From PC01, it couldn't connect either.  

![Remote Desktop error](screenshots/rdp-error.png)

## What I checked

I had help from an AI assistant to decide what to check.  

1. **The port forwarding rule.** It was correct: 127.0.0.1 port 3390 on my laptop goes to 10.10.10.10 port 3389.  
2. **The network.** PC01 could ping DC01, so the two machines could reach each other.  
3. **The firewall on DC01.** The Remote Desktop rules were allowed.  
4. **The port.** From PC01, `Test-NetConnection 10.10.10.10 -Port 3389` failed, even though ping worked.  

![Port 3389 test failed](screenshots/port-3389-test.png)  
The ping to DC01 succeeds, but the connection to port 3389 fails. The machine answers, but nothing is accepting Remote Desktop connections.  

5. **The server itself.** On DC01, I opened **Resource Monitor > Network > Listening Ports**. Port 3389 was not in the list.

## The cause

Remote Desktop was not listening on DC01. The network, the rule and the firewall were fine, but nothing on the server was waiting for the connection. I did not find out why it wasn't listening.

## What I did

I restarted DC01, and Remote Desktop started listening.

## Proof

I opened a Remote Desktop session to DC01 from my laptop through `127.0.0.1:3390`, and it has worked since.

## What I learned

- A successful ping only shows that the machine answers. It doesn't show that a service on it is working.  
- An open firewall doesn't help if nothing is listening on the port.  
- Failing from two different computers pointed to the server, not to my laptop.  
- Resource Monitor shows listening ports without any commands.  