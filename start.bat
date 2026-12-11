@echo off
setlocal

cd /d "%~dp0"
if errorlevel 1 (
  echo Failed to enter the project directory.
  pause
  exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
  echo Node.js was not found. Install the project-required Node.js version and try again.
  pause
  exit /b 1
)

node -e "const [major,minor]=process.versions.node.split('.').map(Number);if(major<24||(major===24&&minor<18))process.exit(1)" >nul 2>&1
if errorlevel 1 (
  echo Node.js 24.18.0 or newer is required.
  pause
  exit /b 1
)

where pnpm >nul 2>&1
if errorlevel 1 (
  echo pnpm was not found. Install the project-required pnpm version and try again.
  pause
  exit /b 1
)

for /f "delims=" %%V in ('pnpm --version') do set "PNPM_VERSION=%%V"
if not "%PNPM_VERSION%"=="10.26.2" (
  echo pnpm 10.26.2 is required. Detected: %PNPM_VERSION%
  pause
  exit /b 1
)

if not exist "node_modules\.bin\astro.cmd" (
  echo Project dependencies are missing. Run pnpm install --frozen-lockfile, then start again.
  pause
  exit /b 1
)

echo Starting the local development server...
echo Preferred port: 4322. Astro will select the next available port if needed.
echo The browser will open the actual server address after startup.
echo Keep this window open while developing. Press Ctrl+C to stop the server.
call pnpm exec astro dev --host 127.0.0.1 --port 4322 --open

if errorlevel 1 (
  echo The development server exited with an error.
  pause
  exit /b 1
)

endlocal
