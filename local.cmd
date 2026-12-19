@echo off
setlocal
cd /d "%~dp0"
set "BIN=%CD%\.venv\node\Scripts"
set "PATH=%BIN%;%PATH%"
if /i "%~1"=="setup" goto setup
if not exist "%BIN%\pnpm.cmd" (
    echo Run local.cmd setup first.
    exit /b 1
)
if "%~1"=="" (
    call "%BIN%\pnpm.cmd" dev
) else (
    call "%BIN%\pnpm.cmd" %*
)
exit /b %errorlevel%

:setup
if not exist ".venv\Scripts\python.exe" (
    uv venv .venv || exit /b 1
)
if not exist "%BIN%\node.exe" (
    uv pip install --python .venv\Scripts\python.exe nodeenv==1.12.0 || exit /b 1
    .venv\Scripts\python.exe -m nodeenv --node=24.21.0 .venv\node || exit /b 1
)
if not exist "%BIN%\pnpm.cmd" (
    call "%BIN%\npm.cmd" install -g --prefix "%BIN%" pnpm@10.33.0 --registry=https://registry.npmjs.org --no-audit || exit /b 1
)
call "%BIN%\pnpm.cmd" install --frozen-lockfile --registry=https://registry.npmjs.org --store-dir=.venv/store
exit /b %errorlevel%
