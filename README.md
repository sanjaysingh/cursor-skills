# Cursor Skills

Personal Agent Skills for Cursor IDE, managed in version control and installed to `~/.cursor/skills/`.

## Available Skills

| Skill | Description |
|-------|-------------|
| `ship-it` | Automates PR creation, CI monitoring, auto-merge, and post-merge cleanup |

## Installation

### First Time Setup

```bash
# Clone this repository
git clone https://github.com/sanjaysingh/cursor-skills.git ~/cursor-skills
cd ~/cursor-skills

# Install skills to Cursor
./install.sh
```

### Update After Pulling Changes

```bash
cd ~/cursor-skills
git pull
./install.sh
```

## Adding New Skills

1. Create a new directory: `mkdir my-new-skill`
2. Add `SKILL.md` with the skill definition
3. Run `./install.sh` to install it
4. Commit and push to GitHub

## Directory Structure

```
cursor-skills/
├── README.md
├── install.sh
├── ship-it/
│   └── SKILL.md
└── future-skill/
    └── SKILL.md
```

## How It Works

The `install.sh` script copies all skill directories to `~/.cursor/skills/`, where Cursor automatically discovers and loads them.

## Syncing Across Machines

1. Clone this repo on any machine
2. Run `./install.sh`
3. Your skills are immediately available in Cursor
