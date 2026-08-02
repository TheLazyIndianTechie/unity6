# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.4.0] - 2026-08-02

### Added
- ⚡ **Native C# Pipeline Commands (`[CliCommand]`)** — Implemented C# static method command registration using `com.unity.pipeline` attributes (`[CliCommand]`, `[CliArg]`) in `resources/Editor/PipelineProfilerCommands.cs` and `resources/Editor/PipelineSettingsCommands.cs`.
- 💻 **Live Code Evaluation (`unity command eval`)** — Comprehensive documentation and usage guidelines for executing live C# expressions (`unity command eval`) and C# script files (`unity command eval_file`) directly inside running Unity processes without recompilation.

## [1.3.0] - 2026-08-02

### Added
- ⏱️ **Profiling Data Parser (`scripts/profile_performance.py`)** — Parses Unity profiler logs for CPU frame time, GC allocations, draw calls, and estimates FPS against platform budgets (Mobile, Standalone, WebGL).
- 🎮 **Automated Profiling Session Runner (`scripts/run_profiling_session.sh`)** — Executes headless game runs or PlayMode test suites with active profiler logging enabled.

## [1.2.0] - 2026-08-02

### Added
- 🔍 **Editor Log Parser & Diagnostics (`scripts/parse_editor_log.py`)** — Automated parsing of `Editor.log` to extract errors, warnings, stack traces, and Safe Mode triggers in JSON or text format.
- 🧹 **Project Clean & Cache Purge (`scripts/clean_project.sh`)** — Utility to clear `Temp/`, `Logs/`, `obj/`, lockfiles, and `Library/`.
