<#
    ONN-Light v4 Uninstaller
    - Removes desktop shortcuts
    - Deletes C:\ONN-Light
#>

[CmdletBinding()]
param()

Add-Type -AssemblyName System.Windows.Forms

$installDir = 'C:\ONN-Light'
$desktop    = [Environment]::GetFolderPath('Desktop')

$shortcuts = @(
    'ONN Light - Solid Red.lnk',
    'ONN Light - Flash Red.lnk',
    'ONN Light - Light Off.lnk'
) | ForEach-Object { Join-Path $desktop $_ }

$confirm = [System.Windows.Forms.MessageBox]::Show(
    "This will remove ONN_Light v4, delete C:\ONN-Light, and remove its desktop shortcuts.`r`n`r`nDo you want to continue?",
    'ONN_Light Uninstall',
    [System.Windows.Forms.MessageBoxButtons]::YesNo,
    [System.Windows.Forms.MessageBoxIcon]::Warning
)

if ($confirm -ne [System.Windows.Forms.DialogResult]::Yes) {
    exit 0
}

foreach ($sc in $shortcuts) {
    if (Test-Path $sc) {
        Remove-Item $sc -Force -ErrorAction SilentlyContinue
    }
}

if (Test-Path $installDir) {
    Remove-Item $installDir -Recurse -Force -ErrorAction SilentlyContinue
}

[System.Windows.Forms.MessageBox]::Show(
    "ONN_Light v4 has been removed.",
    'ONN_Light Uninstall',
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information
) | Out-Null

exit 0
