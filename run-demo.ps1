# BNSF Quote Automation POC - Demo Runner Script
# PowerShell script to set up and run the demo

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('setup', 'dev', 'build', 'preview', 'test', 'e2e', 'clean', 'help')]
    [string]$Action = 'help'
)

# Colors for output
function Write-Info { Write-Host $args -ForegroundColor Cyan }
function Write-Success { Write-Host $args -ForegroundColor Green }
function Write-Warning { Write-Host $args -ForegroundColor Yellow }
function Write-Error-Custom { Write-Host $args -ForegroundColor Red }

# Banner
function Show-Banner {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║   BNSF Quote Automation System - POC Demo        ║" -ForegroundColor Cyan
    Write-Host "║   Version 1.0.0                                   ║" -ForegroundColor Cyan
    Write-Host "╚═══════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
}

# Check if Node.js is installed
function Test-NodeInstalled {
    try {
        $nodeVersion = node --version
        Write-Success "✓ Node.js is installed: $nodeVersion"
        return $true
    } catch {
        Write-Error-Custom "✗ Node.js is not installed!"
        Write-Warning "Please install Node.js 18+ from https://nodejs.org/"
        return $false
    }
}

# Check if dependencies are installed
function Test-DependenciesInstalled {
    if (Test-Path "node_modules") {
        Write-Success "✓ Dependencies are installed"
        return $true
    } else {
        Write-Warning "✗ Dependencies are not installed"
        return $false
    }
}

# Setup: Install dependencies
function Invoke-Setup {
    Write-Info "Installing dependencies..."
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Success "✓ Dependencies installed successfully!"
        Write-Info ""
        Write-Info "Next steps:"
        Write-Info "  1. Run 'npm run dev' to start the development server"
        Write-Info "  2. Or use this script: .\run-demo.ps1 -Action dev"
    } else {
        Write-Error-Custom "✗ Failed to install dependencies"
        exit 1
    }
}

# Start development server
function Start-DevServer {
    Write-Info "Starting development server..."
    Write-Info "The app will be available at: http://localhost:5173"
    Write-Info ""
    Write-Success "Demo Credentials:"
    Write-Info "  - Click 'Sign in with BNSF' (no credentials needed)"
    Write-Info "  - Default user: John Smith (Admin role)"
    Write-Info ""
    Write-Warning "Press Ctrl+C to stop the server"
    Write-Info ""
    npm run dev
}

# Build for production
function Invoke-Build {
    Write-Info "Building for production..."
    npm run build
    if ($LASTEXITCODE -eq 0) {
        Write-Success "✓ Build completed successfully!"
        Write-Info "Built files are in the 'dist' directory"
        Write-Info ""
        Write-Info "To preview the build, run: .\run-demo.ps1 -Action preview"
    } else {
        Write-Error-Custom "✗ Build failed"
        exit 1
    }
}

# Preview production build
function Start-Preview {
    Write-Info "Starting preview server..."
    Write-Info "The production build will be available at: http://localhost:4173"
    Write-Info ""
    Write-Warning "Press Ctrl+C to stop the server"
    Write-Info ""
    npm run preview
}

# Run unit tests
function Invoke-Tests {
    Write-Info "Running unit tests..."
    npm run test
    if ($LASTEXITCODE -eq 0) {
        Write-Success "✓ All tests passed!"
    } else {
        Write-Error-Custom "✗ Some tests failed"
        exit 1
    }
}

# Run E2E tests
function Invoke-E2ETests {
    Write-Info "Running E2E tests with Playwright..."
    npm run e2e
    if ($LASTEXITCODE -eq 0) {
        Write-Success "✓ All E2E tests passed!"
    } else {
        Write-Error-Custom "✗ Some E2E tests failed"
        exit 1
    }
}

# Clean build artifacts and node_modules
function Invoke-Clean {
    Write-Warning "This will remove node_modules and dist directories"
    $confirmation = Read-Host "Are you sure? (y/n)"
    if ($confirmation -eq 'y') {
        Write-Info "Cleaning..."
        if (Test-Path "node_modules") {
            Remove-Item -Recurse -Force "node_modules"
            Write-Success "✓ Removed node_modules"
        }
        if (Test-Path "dist") {
            Remove-Item -Recurse -Force "dist"
            Write-Success "✓ Removed dist"
        }
        Write-Success "✓ Clean completed!"
        Write-Info "Run '.\run-demo.ps1 -Action setup' to reinstall dependencies"
    } else {
        Write-Info "Clean cancelled"
    }
}

# Show help
function Show-Help {
    Write-Host "Usage: .\run-demo.ps1 -Action <action>" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Available actions:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  setup       Install dependencies" -ForegroundColor White
    Write-Host "  dev         Start development server (http://localhost:5173)" -ForegroundColor White
    Write-Host "  build       Build for production" -ForegroundColor White
    Write-Host "  preview     Preview production build (http://localhost:4173)" -ForegroundColor White
    Write-Host "  test        Run unit tests" -ForegroundColor White
    Write-Host "  e2e         Run E2E tests with Playwright" -ForegroundColor White
    Write-Host "  clean       Remove node_modules and dist directories" -ForegroundColor White
    Write-Host "  help        Show this help message" -ForegroundColor White
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor Cyan
    Write-Host "  .\run-demo.ps1 -Action setup       # First-time setup" -ForegroundColor Gray
    Write-Host "  .\run-demo.ps1 -Action dev         # Start demo" -ForegroundColor Gray
    Write-Host "  .\run-demo.ps1 -Action build       # Build for production" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Quick Start (First Time):" -ForegroundColor Green
    Write-Host "  1. .\run-demo.ps1 -Action setup" -ForegroundColor Gray
    Write-Host "  2. .\run-demo.ps1 -Action dev" -ForegroundColor Gray
    Write-Host "  3. Open http://localhost:5173 in your browser" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Demo Flow:" -ForegroundColor Yellow
    Write-Host "  See demo-script.md for 2-minute and 10-minute demo scripts" -ForegroundColor Gray
    Write-Host ""
}

# Main execution
Show-Banner

# Check Node.js installation
if (-not (Test-NodeInstalled)) {
    exit 1
}

# Execute action
switch ($Action) {
    'setup' {
        Invoke-Setup
    }
    'dev' {
        if (-not (Test-DependenciesInstalled)) {
            Write-Warning "Dependencies are not installed. Running setup first..."
            Invoke-Setup
            Write-Info ""
        }
        Start-DevServer
    }
    'build' {
        if (-not (Test-DependenciesInstalled)) {
            Write-Error-Custom "Dependencies are not installed. Run '.\run-demo.ps1 -Action setup' first"
            exit 1
        }
        Invoke-Build
    }
    'preview' {
        if (-not (Test-Path "dist")) {
            Write-Error-Custom "Production build not found. Run '.\run-demo.ps1 -Action build' first"
            exit 1
        }
        Start-Preview
    }
    'test' {
        if (-not (Test-DependenciesInstalled)) {
            Write-Error-Custom "Dependencies are not installed. Run '.\run-demo.ps1 -Action setup' first"
            exit 1
        }
        Invoke-Tests
    }
    'e2e' {
        if (-not (Test-DependenciesInstalled)) {
            Write-Error-Custom "Dependencies are not installed. Run '.\run-demo.ps1 -Action setup' first"
            exit 1
        }
        Invoke-E2ETests
    }
    'clean' {
        Invoke-Clean
    }
    'help' {
        Show-Help
    }
}

Write-Host ""
