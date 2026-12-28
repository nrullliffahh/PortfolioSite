$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$javac = Get-Command javac -ErrorAction Stop
$java = Get-Command java -ErrorAction Stop
$buildDir = Join-Path ([System.IO.Path]::GetTempPath()) ("portfolio-migration-" + [guid]::NewGuid().ToString())
$passwordPointer = [IntPtr]::Zero

try {
    $env:PORTFOLIO_DB_HOST = Read-Host 'TiDB host (hostname only)'
    $env:PORTFOLIO_DB_USER = Read-Host 'TiDB username'
    $password = Read-Host 'TiDB password' -AsSecureString
    $passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($password)
    $env:PORTFOLIO_DB_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)

    New-Item -ItemType Directory -Path $buildDir | Out-Null
    $jar = Join-Path $root 'WEB-INF\lib\mysql-connector-j-9.3.0.jar'
    $source = Join-Path $root 'tools\CertificateMigration.java'
    & $javac.Source -encoding UTF-8 -cp $jar -d $buildDir $source
    if ($LASTEXITCODE -ne 0) { throw 'Migration tool compilation failed.' }
    & $java.Source -cp "$buildDir;$jar" CertificateMigration 'C:\xampp\tomcat\portfolio-certificate-files'
    if ($LASTEXITCODE -ne 0) { throw 'Certificate migration failed. Check the error above.' }
} finally {
    Remove-Item Env:\PORTFOLIO_DB_HOST, Env:\PORTFOLIO_DB_USER, Env:\PORTFOLIO_DB_PASSWORD -ErrorAction SilentlyContinue
    if ($passwordPointer -ne [IntPtr]::Zero) {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
    }
    if (Test-Path -LiteralPath $buildDir) {
        Remove-Item -LiteralPath $buildDir -Recurse -Force
    }
}
