#!/usr/bin/env python3
"""
profile_performance.py - Unity 6 Profiling Data Parser & Optimization Analyzer.
Parses profiler logs or memory dumps to analyze CPU frame time, GC allocations, draw calls, and memory usage.
"""

import sys
import re
import json
import argparse
from pathlib import Path

# Performance budgets per platform target (frame time in ms, max GC alloc per frame in KB)
PLATFORM_BUDGETS = {
    "Mobile": {"max_frame_time_ms": 16.6, "target_fps": 60, "max_gc_alloc_kb": 0.0, "max_draw_calls": 150},
    "Standalone": {"max_frame_time_ms": 16.6, "target_fps": 60, "max_gc_alloc_kb": 10.0, "max_draw_calls": 1000},
    "WebGL": {"max_frame_time_ms": 33.3, "target_fps": 30, "max_gc_alloc_kb": 0.0, "max_draw_calls": 200},
}

def analyze_profiler_log(log_path, platform="Mobile"):
    if not Path(log_path).exists():
        return {"error": f"Profiler log not found at {log_path}"}

    budget = PLATFORM_BUDGETS.get(platform, PLATFORM_BUDGETS["Mobile"])
    
    frame_times = []
    gc_allocs = []
    draw_calls = []
    warnings = []

    # Parse sample profiler output or log
    with open(log_path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            line_str = line.strip()
            # Match Frame Time (e.g. FrameTime: 14.2ms)
            ft_match = re.search(r'FrameTime:\s*([\d.]+)\s*ms', line_str, re.IGNORECASE)
            if ft_match:
                frame_times.append(float(ft_match.group(1)))

            # Match GC Allocations (e.g. GCAlloc: 124KB)
            gc_match = re.search(r'GCAlloc:\s*([\d.]+)\s*KB', line_str, re.IGNORECASE)
            if gc_match:
                gc_allocs.append(float(gc_match.group(1)))

            # Match Draw Calls / Batches (e.g. DrawCalls: 85)
            dc_match = re.search(r'DrawCalls:\s*(\d+)', line_str, re.IGNORECASE)
            if dc_match:
                draw_calls.append(int(dc_match.group(1)))

    avg_ft = sum(frame_times) / len(frame_times) if frame_times else 0.0
    max_ft = max(frame_times) if frame_times else 0.0
    avg_fps = (1000.0 / avg_ft) if avg_ft > 0 else 0.0
    total_gc_alloc = sum(gc_allocs)
    max_dc = max(draw_calls) if draw_calls else 0

    # Evaluate against platform budget
    if max_ft > budget["max_frame_time_ms"]:
        warnings.append(f"⚠️ Peak frame time ({max_ft:.2f}ms) exceeds target budget ({budget['max_frame_time_ms']}ms for {budget['target_fps']} FPS).")
    if total_gc_alloc > 0 and budget["max_gc_alloc_kb"] == 0.0:
        warnings.append(f"⚠️ Runtime GC allocations detected ({total_gc_alloc:.2f}KB). Aim for 0B GC alloc per frame on {platform} to prevent hitching.")
    if max_dc > budget["max_draw_calls"]:
        warnings.append(f"⚠️ Draw call count ({max_dc}) exceeds platform budget ({budget['max_draw_calls']} for {platform}). Use SRP Batcher or GPU Instancing.")

    return {
        "log_path": str(log_path),
        "platform": platform,
        "metrics": {
            "avg_frame_time_ms": round(avg_ft, 2),
            "max_frame_time_ms": round(max_ft, 2),
            "estimated_avg_fps": round(avg_fps, 1),
            "total_gc_alloc_kb": round(total_gc_alloc, 2),
            "max_draw_calls": max_dc
        },
        "budget_thresholds": budget,
        "optimization_warnings": warnings
    }

def main():
    parser = argparse.ArgumentParser(description="Analyze Unity Profiler output for performance optimizations.")
    parser.add_argument("log_path", help="Path to profiler log file")
    parser.add_argument("--platform", choices=["Mobile", "Standalone", "WebGL"], default="Mobile", help="Target platform for budget analysis")
    parser.add_argument("--json", action="store_true", help="Output results as JSON")
    args = parser.parse_args()

    results = analyze_profiler_log(args.log_path, platform=args.platform)

    if args.json:
        print(json.dumps(results, indent=2))
    else:
        print("=== Unity 6 Profiling & Optimization Analysis ===")
        print(f"Target Platform: {results.get('platform')}")
        metrics = results.get("metrics", {})
        print(f"Average Frame Time: {metrics.get('avg_frame_time_ms')} ms (~{metrics.get('estimated_avg_fps')} FPS)")
        print(f"Peak Frame Time:    {metrics.get('max_frame_time_ms')} ms")
        print(f"Total GC Alloc:     {metrics.get('total_gc_alloc_kb')} KB")
        print(f"Max Draw Calls:     {metrics.get('max_draw_calls')}")
        
        warnings = results.get("optimization_warnings", [])
        if warnings:
            print("\n--- Optimization Warnings & Bottlenecks ---")
            for w in warnings:
                print(f"  {w}")
        else:
            print("\n🎉 All performance metrics are within platform budget target!")

if __name__ == "__main__":
    main()
