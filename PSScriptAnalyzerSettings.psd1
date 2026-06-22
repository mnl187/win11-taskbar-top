@{
    # Write-Host is intentional here: these are user-facing, interactive
    # installer scripts where colored console output is the point.
    ExcludeRules = @(
        'PSAvoidUsingWriteHost'
    )
}
