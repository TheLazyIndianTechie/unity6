# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.5.0] - 2026-08-02

### Added
- 🤖 **Model Context Protocol (`unity mcp`) Integration** — Documented native `unity mcp` commands for configuring AI agent clients (`unity mcp configure antigravity`) and running stdio MCP servers for Unity projects.
- 📡 **Editor Status Diagnostics (`unity status`)** — Documentation and guidelines for inspecting live connected Unity Editor ports, PIDs, projects, and pipeline states.
- 🕹️ **Player Runtime Command Execution (`unity command --runtime`)** — Guidelines for targeting connected Player runtimes by process name or port descriptor file.

## [1.4.0] - 2026-08-02

### Added
- ⚡ **Native C# Pipeline Commands (`[CliCommand]`)** — Implemented C# static method command registration using `com.unity.pipeline` attributes (`[CliCommand]`, `[CliArg]`) in `resources/Editor/PipelineProfilerCommands.cs` and `resources/Editor/PipelineSettingsCommands.cs`.
