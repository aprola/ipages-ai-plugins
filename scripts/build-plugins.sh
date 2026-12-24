#!/usr/bin/env bash
# Builds dist/ipages-chatgpt-plugin.zip and dist/ipages-claude-plugin.zip.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist/chatgpt dist/claude
# ChatGPT / Agent Plugins layout: manifest at the zip root, skills and assets reused from the repo.
cp chatgpt-plugin/plugin.json chatgpt-plugin/mcp.json LICENSE dist/chatgpt/
cp -R skills dist/chatgpt/skills
mkdir dist/chatgpt/assets && cp assets/logo-256.png assets/logo-512.png dist/chatgpt/assets/
(cd dist/chatgpt && zip -qrX ../ipages-chatgpt-plugin.zip . -x '.DS_Store' '*/.DS_Store')
# Claude Code plugin: same files the marketplace install uses.
cp -R .claude-plugin .mcp.json LICENSE skills commands dist/claude/
(cd dist/claude && zip -qrX ../ipages-claude-plugin.zip . -x '.DS_Store' '*/.DS_Store')
rm -rf dist/chatgpt dist/claude
ls -l dist
