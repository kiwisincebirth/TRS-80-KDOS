
## Version - Beta 3

#### Unreleased

New Features
* 

Improvements
* 

Bug Fixes
*

## Version - Beta 2

#### November 2026

Headline features
* DOS Command line Input History
* Logical drive's :1 - :9 using ASSIGN Command
* Upgraded DIR, COPY, DEL, MOVE, RENAME Commands
* DIR command can be aborted with BREAK
* "/USR" directory fallback, if no file found
* Basic Sequential File IO support
* Basic KILL "FILENAME" added
* Basic CMD "COMMAND" added
* Vastly improved User Guide

New Features
* [RS] DOS Command line Input History, with up to 20 items
* [RS] Basic CMD "COMMAND" to execute DOS internal commands
* [RS] Sequential BASIC OPEN, CLOSE, PRINT#, INPUT#, LINE INPUT# and EOF, with up to 16 files
* [RS] DOS file-byte I/O through ROM GET/PUT for open FCBs with one-byte records (paged DOS)
* [RS] IOCHECK.BAS and SIMPLEIO.BAS hardware tests under SYS/test in the SD-card build
* [MP] Added "/USR" directory for common files (poor man's PATH)
* [MP] ASSIGN command to map Logical Drives :1 thru :9
* [MP] BOOT command, REBOOT RESTART, jumps to $0 in ROM
* [MP] COPY command with supports Paths, Logical Drives and Wildcards
* [MP] DIR command fully supports Paths, Logical Drives and Wildcards 
* [MP] DEL command with supports Paths, Logical Drives and Wildcards
* [MP] FREE command display volume information
* [MP] MOVE command with support for Paths, Logical Drives and Wildcards
* [MP] REN command with support for Paths, Logical Drives and Wildcards
* [MP] Basic KILL "FILE/EXT" command
* [MP] @DATE and @TIME DOS API support

Improvements
* [RS] DIR command supports BREAK to abort
* [MP] Vastly improved User Guide
* [MP] CWD Command added as an alias to PWD
* [MP] RMDIR Command added as an alias to DELETE
* [MP] HELP command, added some missing commands
* [MP] HELP command, non-paged version now excludes unsupported commands
* [MP] Error message, when removing a directory that isnt empty
* [MP] Error Message, when creating directory that already exists
* [MP] Technical Loader code in Extra Ram move it to $4000

Bug Fixes
* [MP] Bug with DOS LOAD command failure in emulation
* [MP] Fix Issues with nesting &H &O INSTR TIME$ BASIC functions.

## Version - Beta 1

#### June 2026

Original Version
