#!/usr/bin/env python3
"""
configure_settings.py - Configures Unity 6 project settings (Color Space, Scripting Backend, Architectures).
"""

import sys
import re
import argparse
from pathlib import Path

def configure_color_space(project_path, color_space):
    settings_file = Path(project_path) / "ProjectSettings" / "ProjectSettings.asset"
    if not settings_file.exists():
        print(f"Error: {settings_file} not found.")
        return False

    with open(settings_file, "r", encoding="utf-8") as f:
        content = f.read()

    # Color space values in Unity ProjectSettings.asset: 0 = Gamma, 1 = Linear
    space_val = 1 if color_space.lower() == "linear" else 0
    new_content = re.sub(r"m_ActiveColorSpace: \d", f"m_ActiveColorSpace: {space_val}", content)

    with open(settings_file, "w", encoding="utf-8") as f:
        f.write(new_content)

    print(f"✅ Set ActiveColorSpace to {color_space} ({space_val})")
    return True

def main():
    parser = argparse.ArgumentParser(description="Configure Unity Project Settings.")
    parser.add_argument("project_path", help="Path to Unity project")
    parser.add_argument("--color-space", choices=["Linear", "Gamma"], help="Set Active Color Space")
    args = parser.parse_args()

    if args.color_space:
        configure_color_space(args.project_path, args.color_space)

if __name__ == "__main__":
    main()
