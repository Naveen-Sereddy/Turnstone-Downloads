# Exercise the exact registration validator used by the public Windows install check.
$ErrorActionPreference = 'Stop'
$workflow = Get-Content (Join-Path $PSScriptRoot '../workflows/verify-published-windows.yml') -Raw
$match = [regex]::Match($workflow, '(?ms)^        run: \|\r?\n(?<body>          \$ErrorActionPreference[^\n]+\n          \$nativeArch.*)\z')
if (!$match.Success) { throw 'Installation workflow step missing.' }
$ast = [Management.Automation.Language.Parser]::ParseInput($match.Groups['body'].Value,[ref]$null,[ref]($errors=$null))
if ($errors) { throw ($errors | Out-String) }
$helper = $ast.Find({param($n) $n -is [Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq 'Assert-InstalledRegistration'},$true)
$id = $ast.Find({param($n) $n -is [Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -ceq '$uninstallRegistrationId'},$true)
if (!$helper -or !$id) { throw 'Registration validator or product identifier missing.' }
Invoke-Expression $id.Extent.Text
Invoke-Expression $helper.Extent.Text
$folder = Join-Path ([IO.Path]::GetTempPath()) ('turnstone-registration-' + [guid]::NewGuid())
try {
    [IO.Directory]::CreateDirectory($folder) | Out-Null
    $exe = Join-Path $folder 'Turnstone.exe'
    $uninstaller = Join-Path $folder 'Uninstall Turnstone.exe'
    [IO.File]::WriteAllText($uninstaller, 'inert fixture')
    $record = @{Id='4d775216-4298-5fbc-a6bc-b4d60dafd642'; Name='Turnstone 0.3.1'; Version='0.3.1'; Command=('"' + $uninstaller + '" /currentuser')}
    Assert-InstalledRegistration $record '0.3.1' $exe
    foreach ($wrong in @(@{Id='unrelated'},@{Name='Turnstone'},@{Version='0.3.0'},@{Command='"another.exe" /currentuser'})) {
        $copy = $record.Clone()
        foreach ($key in $wrong.Keys) { $copy[$key] = $wrong[$key] }
        $rejected = $false
        try { Assert-InstalledRegistration $copy '0.3.1' $exe } catch { $rejected = $true }
        if (!$rejected) { throw 'Incorrect registration passed.' }
    }
    Remove-Item -LiteralPath $uninstaller
    $rejected = $false
    try { Assert-InstalledRegistration $record '0.3.1' $exe } catch { $rejected = $true }
    if (!$rejected) { throw 'Missing registered uninstaller passed.' }
    'Passed six installed-product registration cases.'
} finally { if (Test-Path $folder) { Remove-Item $folder -Recurse -Force } }
