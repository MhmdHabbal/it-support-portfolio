# Real ticket: PC01's clock was 10 hours behind

This wasn't an exercise. I found it while reading the logs in Lab 2.  

**Date:** 23 December 2026  
**Machine:** PC01, Windows 10 Pro virtual machine

## The problem
Nobody reported it. While reading Event Viewer on PC01, I noticed it said it last refreshed at 1:44 AM, but the real time in Beirut was 11:46 AM.  

![Event Viewer showing the wrong time](screenshots/before-event-viewer.png)

## What I checked
1. **The difference:** exactly 10 hours behind. That points to a wrong time zone, not a broken clock, because the minutes were right.  
2. **PC01's time zone setting:** it was still on US Pacific time from Windows setup. I never changed it when I installed PC01.  
3. **DC01:** I had set it to Beirut myself before Lab 1, so only PC01 was wrong.

## The cause
During setup, PC01 kept a default time zone that I didn't change. The clock itself was correct, but it was displayed in the wrong time zone.

## What I did
On PC01, I opened **Settings > Time & Language > Date & time**, turned off **Set time zone automatically**, and chose **(UTC+02:00) Beirut**.

## Proof
![PC01 set to Beirut](screenshots/after-time-zone.png)  
The time zone is Beirut, and the time matches the real time. **Set time automatically** is on, and the clock synced with time.windows.com.  

![Event Viewer after the fix](screenshots/after-event-viewer.png)  
Event Viewer now shows the real time. Older events moved by exactly 10 hours too: logs that showed 20 December at 3:34 PM now show 21 December at 1:34 AM.

## What I learned
- Windows records events in UTC, one world time, and only displays them in the local time zone. Changing the time zone corrected the display of every old event at once, without rewriting anything.  
- Wrong times in logs make it hard to match a problem to when the user saw it.  
- In a domain, a clock that's too far off can stop people from signing in, so time is worth checking early.  
- At a real company, I would set the time zone in the computer's setup image or by policy, instead of fixing each PC by hand.