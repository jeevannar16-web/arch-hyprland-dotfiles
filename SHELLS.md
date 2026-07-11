# 🐚 Command-Line Shells for Linux

> Your shell is your home on the command line. This guide covers five shells
> from conservative to bleeding-edge, so you can pick the one that fits.

---

## What Is a Shell?

```
┌──────────────────────────────────────────────────────────────┐
│                        YOUR TERMINAL                         │
│                                                              │
│   ┌──────────────┐        ┌──────────────┐                   │
│   │              │        │              │                   │
│   │    SHELL     │───────▶│  KERNEL      │                   │
│   │  (hyprland)  │        │  (Linux)     │                   │
│   │              │◀───────│              │                   │
│   └──────────────┘        └──────────────┘                   │
│                                                              │
│   The SHELL reads your commands, interprets them,            │
│   and asks the KERNEL to do the work.                        │
└──────────────────────────────────────────────────────────────┘
```

A **shell** is a program that:
- Reads text you type
- Interprets it as commands
- Runs programs on your behalf
- Connects programs together with pipes (`|`)

Think of it as a **translator** between you and the computer.

---

## ⭐ Fish — The Recommended Default

> **"Just works" out of the box with zero config.**

**Website:** <https://fishshell.com>

### What Is It?

Fish (**F**riendly **I**nteractive **Sh**ell) is designed to be immediately
useful with zero configuration. It ships with:

- History-based autosuggestions as you type
- Syntax highlighting in real-time
- Tab completion that actually works without setup
- A built-in **web-based configuration UI** at `http://localhost:8080`

```
  You type:        Fish suggests:
  ┌──────────────┐
  │ git che|     │  git checkout
  │              │  ──────────────────────────────
  │              │  git cherry-pick
  │              │  git check-attr
  └──────────────┘
```

### Why Use It?

| Benefit            | Details                                        |
| ------------------ | ---------------------------------------------- |
| Zero config        | Autosuggestions, completions, and highlighting work immediately |
| Web config UI      | Change colors, keybindings, functions visually  |
| Predictable        | No surprises — sensible defaults everywhere     |
| Fast               | Written in C, launches quickly                 |

### When to Use It?

- You want a shell that **just works** without dotfile tinkering
- You're tired of hours spent configuring your environment
- You want something friendly for daily use

### Who Is It For?

Perfect for: beginners, people who value their time, anyone who wants
a polished experience without fighting config files.

### Quick Install

```bash
# Arch Linux
sudo pacman -S fish

# Set as default shell
chsh -s /usr/bin/fish

# Open config UI
web_config
```

### Configuration Files

```
~/.config/fish/
├── config.fish          # Main config (functions, aliases, env vars)
├── functions/           # Auto-loaded function files
├── completions/         # Custom completions
└── conf.d/              # Snippets loaded at startup
```

### Reference

| Resource                          | Link                                           |
| --------------------------------- | ---------------------------------------------- |
| Official docs                     | <https://fishshell.com/docs/current/>          |
| Fish cookbook                      | <https://fishshell.com/docs/current/tutorial.html> |
| Fish on Arch Wiki                 | <https://wiki.archlinux.org/title/Fish>        |

**[Back to Top](#-command-line-shells-for-linux)**
**See also:** [ARCHITECTURE.md](./ARCHITECTURE.md)

---

### 📊 Why Fish? — The User Psychology

Fish isn't just "another shell" — it solves a **real frustration**: most shells require hours of config to be usable. Fish flips that.

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                 THE PROBLEM WITH BASH / ZSH                                  │
│                                                                              │
│  You install Linux. You open the terminal.                                   │
│  It's a white text on black background. No colors. No suggestions.           │
│  You spend 3 hours copying dotfiles from r/unixporn.                         │
│  Your prompt looks cool... but typing still feels like 1992.                 │
│                                                                              │
│                 WHAT FISH CHANGES                                            │
│                                                                              │
│  Type "git com" → Fish suggests "git commit" (in grey, before you type it)   │
│  Type "rm -rf /" → Fish highlights it in RED (danger!)                       │
│  Type "cd" → Fish shows you directories as you tab through them              │
│  Type "docker ps --" → Fish shows ALL docker flags in a dropdown             │
│                                                                              │
│  All of this works the INSTANT you install Fish. Zero config. Zero plugins.  │
│  That's why it's NOT "just another shell" — it's a fundamentally            │
│  different philosophy: the shell should adapt to YOU, not the other way.     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Who actually uses Fish?** Developers, sysadmins, and anyone who types in a terminal more than 10 minutes a day. It's particularly popular among:
- 🐍 Python/JS devs who want autocomplete for their tools
- 🐳 Docker users who type long container commands
- 🎓 Linux beginners who want training wheels without sacrificing power
- 🏢 People who use 10+ CLI tools daily and are tired of remembering flags

**The tradeoff:** Fish isn't fully POSIX-compliant. Some Bash scripts won't run in Fish. But Fish has built-in `bash -c` fallback, and most scripts handle the shebang (`#!/bin/bash`) correctly — they'll use Bash, not Fish.

**One thing Fish users all say:**
> *"I tried Fish for a weekend. I never went back. Typing in Bash now feels like dial-up."*

---

## Zsh — The Customizer's Paradise

> **Infinitely configurable through plugins and frameworks.**

**Website:** <https://www.zsh.org>

### What Is It?

Zsh (**Z** **sh**ell) is a powerful shell that extends Bash with thousands
of features. Most famously, it's the shell behind **Oh-My-Zsh** — the
framework that made Zsh the most popular "power user" shell.

```
  ┌─────────────────────────────────────────┐
  │              OH-MY-ZSH                  │
  │  ┌─────────┐  ┌─────────┐  ┌─────────┐ │
  │  │ Plugin  │  │ Plugin  │  │ Plugin  │ │
  │  │  git    │  │ docker  │  │  npm    │ │
  │  └────┬────┘  └────┬────┘  └────┬────┘ │
  │       │            │            │       │
  │       ▼            ▼            ▼       │
  │  ┌─────────────────────────────────┐    │
  │  │         ZSH SHELL               │    │
  │  └─────────────────────────────────┘    │
  └─────────────────────────────────────────┘
```

### Why Use It?

| Benefit              | Details                                       |
| -------------------- | --------------------------------------------- |
| Plugin ecosystem     | 200+ bundled plugins (git, docker, npm, etc.) |
| Theme support        | Hundreds of themes like Powerlevel10k         |
| Globbing             | Powerful filename expansion                   |
| Shared history       | History shared across all terminal windows    |

### When to Use It?

- You want to **tweak every detail** of your shell experience
- You like the idea of a plugin-based workflow
- You've seen Powerlevel10k and want that prompt

### Who Is It For?

For: dotfile enthusiasts, developers who customize extensively, anyone
coming from Bash who wants **more**.

### Quick Install

```bash
# Arch Linux
sudo pacman -S zsh

# Install Oh-My-Zsh (one-liner)
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Set as default shell
chsh -s /usr/bin/zsh
```

### Configuration Files

```
~/.zshrc              # Main config (aliases, plugins, theme)
~/.zsh_history        # Command history
~/.oh-my-zsh/         # Oh-My-Zsh installation
```

### Reference

| Resource                          | Link                                           |
| --------------------------------- | ---------------------------------------------- |
| Zsh manual                        | <https://zsh.sourceforge.io/Doc/>              |
| Oh-My-Zsh                         | <https://ohmyz.sh>                             |
| Powerlevel10k theme               | <https://github.com/romkatv/powerlevel10k>     |
| Zsh on Arch Wiki                  | <https://wiki.archlinux.org/title/Zsh>         |

**[Back to Top](#-command-line-shells-for-linux)**
**See also:** [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## Bash — The Universal Standard

> **The default shell everywhere. Learn this first.**

**Website:** <https://www.gnu.org/software/bash>

### What Is It?

Bash (**B**ourne **A**gain **Sh**ell) is the default shell on virtually
every Linux distribution and macOS (until Catalina). If you write a shell
script, you're probably writing Bash.

```
  ┌───────────────────────────────────────┐
  │           BASH IS EVERYWHERE          │
  │                                       │
  │   Servers  ✓  Dockerfiles  ✓         │
  │   CI/CD    ✓  Cron jobs    ✓         │
  │   Raspberry Pi ✓  Embedded   ✓       │
  │                                       │
  │   If it runs Linux, it has Bash.      │
  └───────────────────────────────────────┘
```

### Why Use It?

| Benefit           | Details                                       |
| ----------------- | --------------------------------------------- |
| Universal         | Pre-installed on almost every system           |
| POSIX compatible  | Scripts work everywhere                        |
| Massive knowledge base | Everyone knows it, tons of tutorials     |
| Battle-tested     | 30+ years of stability                        |

### When to Use It?

- You're writing scripts meant to run on **any** server
- You need something that works **everywhere** without installs
- You're a sysadmin managing remote machines
- You don't want to think about your shell

### Who Is It For?

For: everyone. Seriously. Even if you use Fish or Zsh for daily work,
you should know Bash for scripting and remote systems.

### Quick Start

```bash
# It's probably already your default — check with:
echo $SHELL

# Bash config lives in:
# ~/.bashrc      (interactive shell config)
# ~/.bash_profile (login shell config)
```

### Configuration Files

```
~/.bashrc             # Interactive shell config (aliases, prompt, PATH)
~/.bash_profile       # Login shell config (runs once at login)
~/.bash_history       # Command history
```

### Reference

| Resource                          | Link                                           |
| --------------------------------- | ---------------------------------------------- |
| GNU Bash manual                   | <https://www.gnu.org/software/bash/manual/>    |
| Bash Hackers Wiki                 | <https://wiki.bash-hackers.org>                |
| Bash on Arch Wiki                 | <https://wiki.archlinux.org/title/Bash>        |

**[Back to Top](#-command-line-shells-for-linux)**
**See also:** [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## Nushell — The Data Pipeline Shell

> **Treats everything as structured data, not strings.**

**Website:** <https://www.nushell.sh>

### What Is It?

Nushell is a modern shell that rejects the "everything is text" philosophy.
Instead, commands pass around **typed, structured tables**.

```
  TRADITIONAL (Bash):
  ┌──────────┐    "text"    ┌──────────┐
  │  ls -la  │─────────────▶│  grep    │
  │          │              │  awk     │
  └──────────┘              └──────────┘
  Output is raw text you must parse yourself.

  NUSHELL:
  ┌──────────┐   table     ┌──────────┐
  │   ls     │─────────────▶│  where   │
  │          │              │  size >  │
  └──────────┘              └──────────┘
  Output is a typed table. Commands understand structure.
```

### Example: Listing Files

```bash
# Bash — you parse text yourself
ls -la | awk '{print $5, $9}' | sort -rn | head

# Nushell — structure is built in
ls -la | sort-by size | first 10
```

### Why Use It?

| Benefit            | Details                                        |
| ------------------ | ---------------------------------------------- |
| Typed data         | No more string parsing — columns have types    |
| Cross-platform     | Works on Linux, macOS, Windows                  |
| SQL-like pipelines | `where`, `select`, `group-by`, `pivot`         |
| Smart config       | Config files are Nushell themselves (not ini)  |

### When to Use It?

- You work with **structured data** (CSVs, JSON, logs) regularly
- You're tired of `awk | sed | cut | grep` chains
- You want a **modern** shell that feels like a programming language
- You process data and want it to "make sense"

### Who Is It For?

For: data analysts, developers who process logs/data, programmers who
want a shell that behaves like a real language, early adopters.

### Quick Install

```bash
# Arch Linux (AUR)
yay -S nushell

# Or via cargo
cargo install nu

# Set as default shell (optional)
chsh -s /usr/bin/nu
```

### Configuration Files

```
~/.config/nushell/
├── config.nu          # Main configuration
├── env.nu             # Environment variables
└── scripts/           # Your custom scripts
```

### Reference

| Resource                          | Link                                           |
| --------------------------------- | ---------------------------------------------- |
| Nushell book                      | <https://www.nushell.sh/book/>                 |
| Nushell on Arch Wiki              | <https://wiki.archlinux.org/title/Nushell>     |
| Nushell GitHub                    | <https://github.com/nushell/nushell>           |

**[Back to Top](#-command-line-shells-for-linux)**
**See also:** [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## Elvish — The Unusual One

> **A shell that thinks like a programming language.**

**Website:** <https://elv.sh>

### What Is It?

Elvish is an expressive language *and* a shell. It has a clean, unusual
syntax that looks more like a programming language than a shell script.
It emphasizes interactivity *and* scriptability equally.

```
  BASH:                       ELVISH:
  ─────                       ────────
  for f in *.txt; do          for f in *.txt {
    echo "Processing $f"        echo "Processing"$f
    cat "$f" | wc -l          } < $f | wc -l
  done
  ──────────────              ──────────────
  Verbose, special chars      Clean, structured
```

### Why Use It?

| Benefit            | Details                                        |
| ------------------ | ---------------------------------------------- |
| Clean syntax       | No quoting hell, no `$` everywhere             |
| REPL as first-class| Interactive coding alongside shell commands     |
| Built-in data types| Lists, maps, and structs — not just strings    |
| Error handling     | Proper exceptions, not cryptic exit codes      |

### When to Use It?

- You want a shell that's also a **proper scripting language**
- You're curious about unconventional shell design
- You value clean, readable shell scripts
- You want an escape from quoting and escaping

### Who Is It For?

For: programmers, language enthusiasts, people who write complex shell
scripts and want a better tool for it.

### Quick Install

```bash
# Arch Linux (AUR)
yay -S elvish

# Or via Go
go install github.com/elves/elvish@latest

# Set as default (optional)
chsh -s /usr/bin/elvish
```

### Configuration Files

```
~/.config/elvish/
├── rc.elv              # Main config (runs on startup)
└── lib/                # Your custom modules
```

### Reference

| Resource                          | Link                                           |
| --------------------------------- | ---------------------------------------------- |
| Elvish language tour              | <https://elv.sh/learn/>                         |
| Elvish on Arch Wiki               | <https://wiki.archlinux.org/title/Elvish>       |
| Elvish GitHub                     | <https://github.com/elves/elvish>               |

**[Back to Top](#-command-line-shells-for-linux)**
**See also:** [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## 📊 Comparison Table

```
┌────────────┬──────────┬───────────┬───────────┬────────────┬────────────┐
│            │  FISH ⭐  │    ZSH    │   BASH    │  NUSHELL   │  ELVISH    │
├────────────┼──────────┼───────────┼───────────┼────────────┼────────────┤
│ Default on│   No*     │   No      │   Yes     │   No       │   No       │
│ Ease of use│ ★★★★★   │ ★★★★☆    │ ★★★☆☆    │ ★★★☆☆     │ ★★☆☆☆     │
│ Customiz.  │ ★★★☆☆   │ ★★★★★    │ ★★★☆☆    │ ★★★★☆     │ ★★★☆☆     │
│ Scripting  │ ★★★☆☆   │ ★★★★☆    │ ★★★★★    │ ★★★★★     │ ★★★★★     │
│ Plugins    │ Limited  │ Massive   │ Limited   │ Growing    │ Modules    │
│ Startup    │ Fast     │ Slow†     │ Fast      │ Moderate   │ Fast       │
│ Learning   │ Low      │ Low-Med   │ Low       │ Medium     │ High       │
│ Script     │          │           │           │            │            │
│ compat.    │ Bash-ish │ Bash-ish  │ POSIX     │ Own lang   │ Own lang   │
│ Community  │ Large    │ Huge      │ Massive   │ Growing    │ Niche      │
└────────────┴──────────┴───────────┴───────────┴────────────┴────────────┘

 * Fish is default on some systems (e.g., macOS homebrew)
 † Without caching frameworks
```

### Reading the Table

| Score    | Meaning                             |
| -------- | ----------------------------------- |
| ★★★★★   | Best in class, industry standard    |
| ★★★★☆   | Excellent, meets most needs         |
| ★★★☆☆   | Good, covers the basics             |
| ★★☆☆☆   | Minimal, requires learning          |

---

## 🗺️ Decision Flowchart

```
                    What do you want?
                           │
              ┌────────────┴────────────┐
              │                         │
        Just works?              Power & control?
              │                         │
              ▼                         ▼
         ┌────────┐             ┌──────────────┐
         │  FISH  │             │  Want plugins│
         │   ⭐   │             │  & themes?   │
         └────────┘             └──────┬───────┘
                                  Yes  │  No
                                   │   │   │
                                   ▼   │   ▼
                              ┌──────┐ │ ┌──────────┐
                              │ ZSH  │ │ │ Scripting │
                              │+OhMy │ │ │  focus?   │
                              └──────┘ │ └─────┬────┘
                                       │   Yes │  No
                                       │       │   │
                                       │       ▼   ▼
                                       │  ┌──────┐ ┌───────┐
                                       │  │BASH  │ │NUSHELL│
                                       │  └──────┘ └───────┘
                                       │
                                  Or try ELVISH
                                  if you want
                                  something new
```

---

## 🔗 Related

- [ARCHITECTURE.md](./ARCHITECTURE.md) — How this dotfiles repo is structured

---

> **TL;DR:** Start with **Fish**. It works perfectly out of the box. When you
> need power-user customization, try Zsh. Learn Bash for scripting. Explore
> Nushell or Elvish when you want something radically different.
