@{
    Severity = @('Error', 'Warning', 'Information')
    Rules    = @{
        PSUseConsistentWhitespace = @{
            Enable        = $true
            CheckOperator = $true
        }
    }
}
