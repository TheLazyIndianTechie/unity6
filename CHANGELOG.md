# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.6.0] - 2026-08-02

### Added
- 🛠️ **Guided Setup & Environment Pre-Flight Checker (`scripts/guided_setup.sh`)** — 6-stage interactive environment diagnostic checker verifying Unity CLI binary, account authentication (`unity auth status`), license status (`unity license status`), installed Unity 6 editors (`unity editors`), and environment health (`unity doctor`).
- 📋 **Onboarding Evaluation Case** — Added `check-environment-onboarding` to `unity6/evals/evals.json`.

## [1.5.0] - 2026-08-02

### Added
- 🤖 **Model Context Protocol (`unity mcp`) Integration** — Documented native `unity mcp` commands for configuring AI agent clients (`unity mcp configure antigravity`) and running stdio MCP servers for Unity projects.
- 📡 **Editor Status Diagnostics (`unity status`)** — Documentation and guidelines for inspecting live connected Unity Editor ports, PIDs, projects, and pipeline states.
