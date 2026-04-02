#!/bin/bash
# Install script for cursor-skills
# Copies all skills from this repo to ~/.cursor/skills/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.cursor/skills"

echo "Installing cursor-skills..."
echo "Source: $SCRIPT_DIR"
echo "Target: $SKILLS_DIR"
echo ""

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Install each skill
for skill_path in "$SCRIPT_DIR"/*/; do
    skill_name=$(basename "$skill_path")
    
    # Skip if not a directory or is the .git directory
    if [ ! -d "$skill_path" ] || [ "$skill_name" = ".git" ]; then
        continue
    fi
    
    echo "Installing: $skill_name"
    
    # Remove existing skill if present
    if [ -e "$SKILLS_DIR/$skill_name" ]; then
        echo "  Removing existing $skill_name..."
        rm -rf "$SKILLS_DIR/$skill_name"
    fi
    
    # Copy skill to Cursor skills directory
    cp -r "$skill_path" "$SKILLS_DIR/$skill_name"
    echo "  ✓ $skill_name installed"
done

echo ""
echo "All skills installed to: $SKILLS_DIR"
echo "Done!"
