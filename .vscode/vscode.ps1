$ErrorActionPreference = "Stop"

# Get Python virtual env and install conan packages
& "${PSScriptRoot}\setup.ps1"

# Start VS Code and clode this script
Start-Process -WindowStyle Hidden -FilePath code -ArgumentList "-n",`"${PSScriptRoot}/..`"
