# CS Week CTF: challenges and writeups

[![solves](https://github.com/srioo10/cs-week-ctf/actions/workflows/solves.yml/badge.svg)](https://github.com/srioo10/cs-week-ctf/actions/workflows/solves.yml)

Eleven original CTF challenges with player files, writeups and solve scripts that CI runs on every push.

A jeopardy-style capture-the-flag (CTF) contest I designed and ran for **CS Week at IIITDM Kancheepuram**, with the campus Cybersecurity Club.
I wrote every challenge, set up the CTFd platform, and ran the event. 19 participants, 300+ flag submissions.

This repo has the player files, a writeup for each challenge, and a solve script for every one that can be solved offline, written so someone new to CTFs can follow along.

```
NN-challenge-name/
├── WRITEUP.md   ← what it is, how to crack it, what to take away
├── files/       ← exactly what players downloaded from CTFd
└── solve/       ← a short script that solves it (or reproduces the key steps; Lost Original has none, it needs a web image search)
```

## Challenges

| # | Challenge | Category | Points | Solves | The idea |
|---|-----------|----------|-------:|-------:|-----------|
| 01 | [Speedy RSA](01-speedy-rsa/WRITEUP.md) | Crypto | 250 | 2 | Wiener's attack on a small private exponent |
| 02 | [Replay](02-replay/WRITEUP.md) | Misc | 50 | 14 | Reading a plaintext Telnet session from a pcap |
| 03 | [Lights Out](03-lights-out/WRITEUP.md) | Misc | 100 | 5 | Solving the puzzle as linear algebra over GF(2) |
| 04 | [Lone Knight](04-lone-knight/WRITEUP.md) | Misc | 200 | 6 | Following a knight's tour that spells the flag |
| 05 | [Empty File](05-empty-file/WRITEUP.md) | Forensics | 50 | 3 | A program in the Whitespace esolang |
| 06 | [Shifting Sands](06-shifting-sands/WRITEUP.md) | Crypto | 100 | 5 | Breaking Vigenère without the key |
| 07 | [Twice as safe](07-twice-as-safe/WRITEUP.md) | Crypto | 150 | 0 | Meet-in-the-middle on double encryption |
| 08 | [Dvorak Typist](08-dvorak-typist/WRITEUP.md) | Forensics | 400 | 0 | USB HID keystroke capture, Dvorak layout, backspaces |
| 09 | [Deleted Scenes](09-deleted-scenes/WRITEUP.md) | Forensics | 250 | 0 | Recovering deleted files from an ext4 image |
| 10 | [Lost Original](10-lost-original/WRITEUP.md) | OSINT | 250 | 7 | Reverse image search on a disguised photo |
| 11 | [Paper Trail](11-paper-trail/WRITEUP.md) | OSINT | 300 | 5 | Recovering an earlier PDF revision |

Flags are in each writeup, so if you want to try a challenge cold, open only its `files/` folder first.

Solve counts are from the CTFd stats at the end of the event; 0 means no player solved it during the event, the writeup and solve script still work. Four challenges (Replay, Deleted Scenes, Dvorak Typist, Paper Trail) have decoy flags on purpose; the writeups explain how to tell them apart.

## Running the solve scripts

Python 3 (CI uses 3.12), two pip packages and a few standard command-line tools:

```bash
pip install pycryptodome scapy
sudo apt install e2fsprogs poppler-utils     # debugfs, pdftotext/pdfinfo
# sudo dnf install e2fsprogs poppler-utils   # Fedora
```

Run a single script from inside its own `solve/` folder, for example `cd 06-shifting-sands/solve && python3 vigenere.py`.

To check them all at once:

```bash
./check_solves.sh
```

It runs every solve script and checks that its output contains the flag from that challenge's writeup. Ten of the eleven run offline and take about 16 seconds together, about half of it the meet-in-the-middle search in Twice as safe. Lost Original is skipped because its answer comes from a reverse image search on the web, not from the file. The same script runs in GitHub Actions on every push.

## Running it again in CTFd

There is no CTFd backup file in this repo, so CTFd's Backup → Import page cannot load it. Adding the eleven challenges by hand takes about fifteen minutes. For each challenge, in CTFd go to Admin Panel → Challenges → + and pick the standard type. Then, from its `WRITEUP.md`:

- **Name, category and value**: the title and the line under it (for example "Misc · 50 points").
- **Message**: the quoted paragraph near the top. That is the description players saw.
- **Flag**: the `Flag:` line, as a static flag. Mark the Lost Original flag case insensitive, as its writeup says.
- **Files**: upload everything in that challenge's `files/` folder.

Do not add the decoy flags as flags. Set each challenge to visible when you are ready. The [CTFd docs on creating challenges](https://docs.ctfd.io/tutorials/challenges/creating-challenges/) show the same steps with screenshots.

The writeups and solve scripts sit next to the player files, so if you host these for others, give out only the `files/` folders.

## Status

Version 1.0.0. The event is over and the challenges will not change. See [CHANGELOG.md](CHANGELOG.md).

## License

Code (solve scripts) is MIT. Writeups and challenge files are free to reuse for teaching or your own CTF, just credit the source. The photo in *Lost Original* belongs to its Wikimedia Commons author; see that writeup.
