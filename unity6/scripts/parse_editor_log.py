#!/usr/bin/env python3
"""
parse_editor_log.py - Diagnostic utility for Unity Editor logs.
Parses Editor.log for errors, warnings, exceptions, and Safe Mode triggers.
"""

import sys
import re
import json
import argparse
from pathlib import Path

def parse_log(log_path):
    if not Path(log_path).exists():
        return {"error": f"Log file not found at {log_path}", "errors": [], "warnings": [], "safe_mode_detected": False}

    errors = []
    warnings = []
    safe_mode = False
    
    error_patterns = [
        re.compile(r'error CS\d+:.*', re.IGNORECASE),
        re.compile(r'.*Exception:.*', re.IGNORECASE),
        re.compile(r'Fatal error!.*', re.IGNORECASE),
        re.compile(r'\[Error\].*', re.IGNORECASE),
    ]
    warning_patterns = [
        re.compile(r'warning CS\d+:.*', re.IGNORECASE),
        re.compile(r'\[Warning\].*', re.IGNORECASE),
    ]

    with open(log_path, 'r', encoding='utf-8', errors='ignore') as f:
        for line_num, line in enumerate(f, 1):
            line_str = line.strip()
            if "Safe Mode" in line_str or "entering safe mode" in line_str.lower():
                safe_mode = True
            
            for pat in error_patterns:
                if pat.search(line_str):
                    errors.append({"line": line_num, "text": line_str})
                    break
            
            for pat in warning_patterns:
                if pat.search(line_str):
                    warnings.append({"line": line_num, "text": line_str})
                    break

    return {
        "log_path": str(log_path),
        "total_errors": len(errors),
        "total_warnings": len(warnings),
        "safe_mode_detected": safe_mode,
        "errors": errors[:50],
        "warnings": warnings[:50]
    }

def main():
    parser = argparse.ArgumentParser(description="Parse Unity Editor.log for diagnostic errors.")
    parser.add_argument("log_path", help="Path to Editor.log file")
    parser.add_argument("--json", action="store_true", help="Output result as JSON")
    args = parser.parse_args()

    result = parse_log(args.log_path)

    if args.json:
        print(json.dumps(result, indent=2))
    else:
        print("=== Unity Editor Log Diagnostics ===")
        print(f"Log Path: {result.get('log_path')}")
        print(f"Safe Mode Detected: {result.get('safe_mode_detected')}")
        print(f"Total Errors: {result.get('total_errors')}")
        print(f"Total Warnings: {result.get('total_warnings')}")
        if result.get("errors"):
            print("\n--- Critical Errors ---")
            for err in result["errors"]:
                print(f"  Line {err['line']}: {err['text']}")

if __name__ == "__main__":
    main()
