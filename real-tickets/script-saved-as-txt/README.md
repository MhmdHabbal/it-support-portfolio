# Real ticket: PowerShell couldn't find my script

This wasn't an exercise. It happened during Lab 2.  

**Date:** 23 December 2026  
**Machine:** PC01, Windows 10 Pro virtual machine

## The problem
I saved a script as `C:\Lab\Get-PCFacts.ps1` with Notepad. When I ran it in PowerShell as administrator, it said the name was "not recognized".  

![PowerShell can't find the script](screenshots/before-not-found.png)

## What I checked
1. **The folder:** the file seemed to be in `C:\Lab` with the right name.  
2. **The real file name:** in File Explorer, I opened **View > Options > View** and unticked **Hide extensions for known file types**, so Windows shows the full name.  

![The setting I changed](screenshots/extensions-setting.png)  

3. **The file:** its real name was `Get-PCFacts.ps1.txt`, and its type was **Text Document**, not a PowerShell script.  

![The real file name](screenshots/file-really-txt.png)

## The cause
Notepad adds `.txt` to a file's name unless you choose **Save as type: All Files**. Windows hides known extensions by default, so the file looked right, but PowerShell was looking for a `.ps1` file that didn't exist.

## What I did
I renamed the file to `Get-PCFacts.ps1` and ran it again.

## Proof
![The script works](screenshots/after-script-works.png)  
The script ran and showed PC01's details.

## What I learned
- When something says "not found" but you can see it, check the full name.  
- I keep file extensions visible now. It's also safer: with them hidden, a dangerous file such as `invoice.pdf.exe` can look like a PDF.  
- When saving a script in Notepad, choose **Save as type: All Files**.  
- At a real company, I would keep scripts in a shared, managed place instead of retyping them on each PC.