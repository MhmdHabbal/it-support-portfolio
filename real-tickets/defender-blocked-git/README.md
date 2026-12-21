# Real ticket: Windows Defender blocked Git

This wasn't an exercise. It happened while I was setting up this portfolio.

**Date:** 20 December 2026  
**Machine:** my Windows 10 laptop

## The problem

My portfolio folder was in Documents. Windows Defender blocked Git from making changes to the files there.

## What I checked

1. **Which protection was blocking it.** It was Controlled folder access, Defender's ransomware protection. It stops programs it doesn't trust from changing files in protected folders.
2. **Which folders are protected.** I opened **Windows Security > Virus & threat protection > Manage ransomware protection > Protected folders**. Desktop was not in the list on my laptop.

## The cause

Documents is protected by default, and Defender did not treat Git as a trusted program. Nothing was broken. The protection was doing its job.

## What I did

I put the portfolio folder on the Desktop and started a new Git repository there. I left Controlled folder access on.

I could have allowed Git through the protection. I didn't, because moving one folder solved the problem without giving any program more access to my documents.

## Proof

Git created the new repository in the Desktop folder, and Controlled folder access is still turned on.

## What I learned

- When security software blocks something, find out which feature did it and why before changing anything.
- Turning the protection off would have been quicker, but it would have left all my files less safe to fix one folder.
- The Desktop folder isn't covered by this protection, so its real backup is the copy on GitHub.
