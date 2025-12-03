$ErrorActionPreference = "Stop"

$ProjectDir = "$PSScriptRoot/.."
$PyVenvDir = "$ProjectDir/.venv"
$ConanVenvDir = "$ProjectDir/venv/Scripts/"

echo "Checking for Python virtual environment in venv..."
if (! (Test-Path -Path $PyVenvDir)) {
    python -m venv $PyVenvDir
	if (-not $?) {
		Read-Host -Prompt "Press Enter to exit"
		throw "Failed!"
	}
}

echo "Activating Python venv..."
& $PyVenvDir/Scripts/activate.ps1
if (-not $?) {
	Read-Host -Prompt "Press Enter to exit"
	throw "Failed!"
}
# python -m pip install --upgrade pip
python -m pip install --upgrade pip -r $ProjectDir/requirements.txt -i http://mirrors.aliyun.com/pypi/simple/ --trusted-host mirrors.aliyun.com
# python -m pip install --upgrade pip -r $ProjectDir/requirements.txt
if (-not $?) {
	Read-Host -Prompt "Press Enter to exit"
	throw "Failed!"
}

# Get conan packages into shell env
& $ConanVenvDir\activate.ps1
if (-not $?) {
	Read-Host -Prompt "${ConanVenvDir} not found"
	throw "Failed!"
}