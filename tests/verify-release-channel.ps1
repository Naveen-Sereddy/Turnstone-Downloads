# Exercise the workflow's actual download step using a local synthetic release and installer.
$ErrorActionPreference = 'Stop'
$workflow = Get-Content (Join-Path $PSScriptRoot '../.github/workflows/verify-published-windows.yml') -Raw
$pattern = '(?ms)^      - name: Download the published installer[^\n]+\n        shell: pwsh\r?\n        run: \|\r?\n(?<script>.*?)^      - name: '
$match = [regex]::Match($workflow, $pattern)
if (!$match.Success -or $workflow -notmatch '(?m)^        default: production\r?$') { throw 'Expected download step and default production channel.' }
$download = [scriptblock]::Create($match.Groups['script'].Value)
$repo = 'Naveen-Sereddy/Turnstone-Downloads'
$folder = Join-Path ([IO.Path]::GetTempPath()) ('turnstone-release-check-' + [guid]::NewGuid())
$variables = 'GITHUB_REPOSITORY','GITHUB_REF','RUNNER_TEMP','GITHUB_STEP_SUMMARY','RELEASE_TAG','RELEASE_CHANNEL','ASSET_ID','EXPECTED_SHA','SOURCE_REVISION','FILENAME'
$original = @{}
foreach ($name in $variables) { $original[$name] = [Environment]::GetEnvironmentVariable($name) }
try {
    [IO.Directory]::CreateDirectory($folder) | Out-Null
    $env:GITHUB_REPOSITORY = $repo
    $env:GITHUB_REF = 'refs/heads/main'
    $env:RUNNER_TEMP = $folder
    $env:GITHUB_STEP_SUMMARY = Join-Path $folder 'summary.txt'
    $env:ASSET_ID = '1234'
    $env:RELEASE_TAG = 'synthetic-release'
    $env:SOURCE_REVISION = 'a' * 40
    $env:FILENAME = 'Turnstone-Windows-Setup.exe'
    $bytes = [Text.Encoding]::UTF8.GetBytes('Inert Windows installer fixture')
    $env:EXPECTED_SHA = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($bytes)).ToLowerInvariant()
    $url = "https://github.com/$repo/releases/download/$env:RELEASE_TAG"
    $installer = @{ id=1234; state='uploaded'; name=$env:FILENAME; size=$bytes.Length; digest="sha256:$env:EXPECTED_SHA"; browser_download_url="$url/$env:FILENAME" }
    $checksum = @{ state='uploaded'; name=($env:FILENAME + '.sha256'); size=92 }
    $release = @{ draft=$false; prerelease=$false; published_at='2026-01-01T00:00:00Z'; tag_name=$env:RELEASE_TAG; assets=@($installer,$checksum) }
    function Invoke-RestMethod($Uri, $Headers) {
        if ($Uri -cne "https://api.github.com/repos/$repo/releases/tags/$env:RELEASE_TAG" -or $Headers.ContainsKey('Authorization')) { throw 'Expected public release metadata.' }
        return $release
    }
    function Invoke-WebRequest($Uri, $OutFile) {
        if ($Uri -ceq "$url/$env:FILENAME") { [IO.File]::WriteAllBytes($OutFile, $bytes); return }
        if ($Uri -ceq "$url/$env:FILENAME.sha256") { [IO.File]::WriteAllText($OutFile, "$env:EXPECTED_SHA  $env:FILENAME"); return }
        throw 'Unexpected download.'
    }
    function Check($channel, $prerelease, $errorPattern) {
        $env:RELEASE_CHANNEL = $channel
        $release.prerelease = $prerelease
        $failure = $null
        try { & $download } catch { $failure = $_.Exception.Message }
        if ($errorPattern) {
            if (!$failure -or $failure -notmatch $errorPattern) { throw "Fixture expected '$errorPattern' but got '$failure'." }
        } elseif ($failure) { throw $failure }
    }
    Check 'production' $false ''
    Check 'production' $true 'requires a production release'
    Check 'candidate-prerelease' $true ''
    Check 'candidate-prerelease' $false 'requires a published prerelease'
    Check 'unknown' $true 'Unknown release channel'
    $release.draft = $true
    Check 'candidate-prerelease' $true 'published release matching'
    Check 'production' $false 'published release matching'
    $release.draft = $false
    Check 'candidate-prerelease' $null 'published release matching'
    $release.published_at = $null
    Check 'candidate-prerelease' $true 'published release matching'
    $release.published_at = '2026-01-01T00:00:00Z'
    $env:FILENAME = 'Turnstone-Windows-x64-0.3.0-Setup.exe'
    Check 'candidate-prerelease' $true 'universal Windows installer'
    $env:FILENAME = $installer.name
    $installer.digest = 'sha256:' + ('0' * 64)
    Check 'production' $false 'installer identity or digest mismatch'
    Check 'candidate-prerelease' $true 'installer identity or digest mismatch'
    Write-Host 'Passed 12 release-channel and public asset checks.'
} finally {
    foreach ($name in $variables) { [Environment]::SetEnvironmentVariable($name, $original[$name]) }
    if (Test-Path $folder) { Remove-Item $folder -Recurse -Force }
}
