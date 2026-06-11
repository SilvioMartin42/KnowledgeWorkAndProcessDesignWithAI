#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Launch a new Claude process automation project.

.DESCRIPTION
    Validates the environment, collects a problem description, then opens
    Claude Code with the /automate-process skill pre-loaded. Supports both
    interactive and non-interactive (CI/scripted) invocation.

.PARAMETER Problem
    The problem description to decompose into a process. If omitted, you will
    be prompted interactively.

.PARAMETER DryRun
    Print the Claude Code command that would be run without executing it.

.PARAMETER Version
    Override the version suffix (default: auto-incremented from existing folders).

.EXAMPLE
    .\launch-process.ps1
    .\launch-process.ps1 -Problem "analyze competitor pricing strategies"
    .\launch-process.ps1 -Problem "build onboarding flow" -DryRun
#>

param(
    [string]$Problem = "",
    [switch]$DryRun,
    [string]$Version = ""
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Constants ──────────────────────────────────────────────────────────────────
$SCRIPT_DIR   = Split-Path -Parent $MyInvocation.MyCommand.Path
$BASE_DIR     = $SCRIPT_DIR
$SKILL_PATH   = Join-Path (Split-Path -Parent $BASE_DIR) ".claude\skills\automate-process.md"
$PROJECTS_DIR = $BASE_DIR

# ── Helpers ───────────────────────────────────────────────────────────────────
function Write-Header {
    Write-Host ""
    Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "  Claude Process Automation Launcher" -ForegroundColor Cyan
    Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
}

function To-KebabCase([string]$text) {
    $text = $text.ToLower().Trim()
    $text = $text -replace '[^a-z0-9\s-]', ''
    $text = $text -replace '\s+', '-'
    $text = $text -replace '-+', '-'
    # Take first 6 words max
    $words = $text -split '-' | Select-Object -First 6
    return $words -join '-'
}

function Get-NextVersion([string]$dateStr, [string]$kebab) {
    if ($Version -ne "") { return $Version }
    $n = 1
    while (Test-Path (Join-Path $PROJECTS_DIR "${dateStr}_${kebab}_v${n}")) {
        $n++
    }
    return "v$n"
}

# ── Validate environment ───────────────────────────────────────────────────────
Write-Header

if (-not (Test-Path $SKILL_PATH)) {
    Write-Host "ERROR: Skill file not found at:" -ForegroundColor Red
    Write-Host "  $SKILL_PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Ensure you are running from the correct directory:" -ForegroundColor Yellow
    Write-Host "  c:\00_istari_nosync\00_claude skills\Claude process automation\" -ForegroundColor Yellow
    exit 1
}

# Check claude CLI is available
$claudeCmd = Get-Command "claude" -ErrorAction SilentlyContinue
if (-not $claudeCmd) {
    Write-Host "ERROR: 'claude' CLI not found in PATH." -ForegroundColor Red
    Write-Host "Install Claude Code from: https://claude.ai/code" -ForegroundColor Yellow
    exit 1
}

# ── Collect problem description ────────────────────────────────────────────────
if ($Problem -eq "") {
    Write-Host "Describe the problem or goal you want to automate:" -ForegroundColor Yellow
    Write-Host "(Press Enter twice when done)" -ForegroundColor DarkGray
    Write-Host ""
    $lines = @()
    while ($true) {
        $line = Read-Host
        if ($line -eq "" -and $lines.Count -gt 0) { break }
        if ($line -ne "") { $lines += $line }
    }
    $Problem = $lines -join " "
}

if ($Problem.Trim() -eq "") {
    Write-Host "ERROR: No problem description provided." -ForegroundColor Red
    exit 1
}

# ── Compute project folder name ────────────────────────────────────────────────
$dateStr  = Get-Date -Format "yyyy-MM-dd"
$kebab    = To-KebabCase $Problem
$ver      = Get-NextVersion $dateStr $kebab
$projName = "${dateStr}_${kebab}_${ver}"
$projPath = Join-Path $PROJECTS_DIR $projName

Write-Host "Problem   : $Problem" -ForegroundColor White
Write-Host "Project   : $projName" -ForegroundColor White
Write-Host "Skill     : $SKILL_PATH" -ForegroundColor DarkGray
Write-Host ""

# Check for existing project (resume prompt)
$existingVersion = $ver -replace 'v(\d+)', '$1'
if ($existingVersion -ne "1") {
    $prevVer = "v" + ([int]($existingVersion) - 1)
    $prevPath = Join-Path $PROJECTS_DIR "${dateStr}_${kebab}_${prevVer}"
    if (Test-Path $prevPath) {
        Write-Host "Found existing run: $prevPath" -ForegroundColor Yellow
        $choice = Read-Host "Resume previous run (r) or start fresh as $ver (n)?"
        if ($choice -eq 'r') {
            $projPath = $prevPath
            $projName = "${dateStr}_${kebab}_${prevVer}"
            Write-Host "Resuming: $projName" -ForegroundColor Green
        }
    }
}

Write-Host ""

# ── Build Claude prompt ────────────────────────────────────────────────────────
$prompt = "/automate-process $Problem"

# ── Execute or dry-run ─────────────────────────────────────────────────────────
if ($DryRun) {
    Write-Host "DRY RUN — would execute:" -ForegroundColor Magenta
    Write-Host "  cd `"$(Split-Path -Parent $BASE_DIR)`"" -ForegroundColor White
    Write-Host "  claude `"$prompt`"" -ForegroundColor White
    Write-Host ""
    exit 0
}

# Change to project root (one level up from "Claude process automation")
$projectRoot = Split-Path -Parent $BASE_DIR
Write-Host "Launching Claude Code..." -ForegroundColor Green
Write-Host "(Working directory: $projectRoot)" -ForegroundColor DarkGray
Write-Host ""

Set-Location $projectRoot
& claude $prompt

Write-Host ""
Write-Host "Session ended. Project folder (if created): $projPath" -ForegroundColor Cyan
