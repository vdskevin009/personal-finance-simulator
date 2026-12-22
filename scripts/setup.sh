#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.dotnet:$PATH"
if ! dotnet --list-sdks 2>/dev/null | grep -q '^11\.0\.101 '; then
 curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh
 bash /tmp/dotnet-install.sh --version 11.0.101 --install-dir "$HOME/.dotnet"
fi
dotnet restore src/Web/Web.csproj
dotnet restore tests/Core.Tests/Core.Tests.csproj
