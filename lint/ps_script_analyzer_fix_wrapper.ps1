[CmdletBinding(PositionalBinding=$false)]
param(
    [Parameter(Mandatory)][string]$PssaPsd1,
    [string]$Settings,
    [Parameter(ValueFromRemainingArguments)][string[]]$Files
)

Import-Module $PssaPsd1 -ErrorAction Stop

foreach ($file in $Files) {
    $invokeArgs = @{ Path = $file; Fix = $true }
    if ($Settings) { $invokeArgs['Settings'] = $Settings }
    Invoke-ScriptAnalyzer @invokeArgs | Out-Null
}
exit 0
