[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$native = (Get-Item -LiteralPath (Join-Path $PSScriptRoot '..\native')).FullName
$locator = Join-Path ([Environment]::GetFolderPath('ProgramFilesX86')) 'Microsoft Visual Studio\Installer\vswhere.exe'
$vs = & $locator -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if (!$vs) { throw 'The Visual Studio C++ desktop tools and Windows SDK are required.' }
& (Join-Path $vs 'Common7\Tools\Launch-VsDevShell.ps1') -Arch amd64 -HostArch amd64 -SkipAutomaticLocation | Out-Null
$parent = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\')
$folder = 'promilia-gui-test-' + [guid]::NewGuid().ToString('N')
$fixture = [IO.Directory]::CreateDirectory((Join-Path $parent $folder)).FullName
$flags = @('/nologo','/TC','/std:c17','/utf-8','/O2','/MT','/W3','/DUNICODE','/D_UNICODE','/DDEFAULT_LANGUAGE=0',"/I$native")
$libs = @('user32.lib','advapi32.lib','shlwapi.lib','shell32.lib','ole32.lib','oleaut32.lib','uuid.lib','pdh.lib','psapi.lib','taskschd.lib','wbemuuid.lib','winhttp.lib')
function Compile([string[]]$Arguments) {
    & cl.exe @flags @Arguments
    if ($LASTEXITCODE) { throw "Compilation failed in $fixture" }
}
Push-Location -LiteralPath $fixture
try {
    [void][IO.Directory]::CreateDirectory((Join-Path $fixture 'temp'))
    [IO.File]::WriteAllText((Join-Path $fixture '.fixture'), 'isolated fixture')
    Compile (@('/Fefixture.exe', "$PSScriptRoot\fixture-client.c", '/link','/SUBSYSTEM:WINDOWS','user32.lib','shlwapi.lib'))
    # The busy check in this harness considers only clients launched from its own directory.
    Compile (@('/c','/Dgame_busy=system_game_busy', "$native\clients.c"))
    Compile (@('/Fetest.exe', "$PSScriptRoot\win10.c", "$native\common.c", "$native\cache.c", "$native\monitor.c", '/link', 'clients.obj') + $libs)
    & .\test.exe $fixture
    if ($LASTEXITCODE) { throw "Integration tests failed in $fixture" }
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'cache.c') -Destination 'test-cache.c'
    Compile (@('/Fecache-check.exe','test-cache.c', "$native\cache.c", "$native\common.c", '/link') + $libs)
    $regression = [IO.Directory]::CreateDirectory((Join-Path $fixture 'regression')).FullName
    [IO.File]::WriteAllText((Join-Path $regression '.native-cache-test'), 'isolated fixture')
    & .\cache-check.exe $regression
    if ($LASTEXITCODE) { throw "Cache tests failed in $regression" }
} finally {
    Pop-Location
    Get-Process -ErrorAction SilentlyContinue | Where-Object {
        $_.Path -and $_.Path.StartsWith($fixture+'\',[StringComparison]::OrdinalIgnoreCase)
    } | Stop-Process -Force -ErrorAction SilentlyContinue
}
if ([IO.Path]::GetDirectoryName($fixture) -eq $parent -and [IO.Path]::GetFileName($fixture) -eq $folder -and
    [IO.File]::Exists((Join-Path $fixture '.fixture'))) {
    [IO.Directory]::Delete($fixture, $true)
}

# SIG # Begin signature block
# MIIHbwYJKoZIhvcNAQcCoIIHYDCCB1wCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCCnfOJeIz7nQjkj
# JR6S6erKeXw2OZR3t4N3iiozJQk2/aCCBEYwggRCMIICqqADAgECAhAkrpYa0MrH
# uEf6P6t3S1+IMA0GCSqGSIb3DQEBCwUAMDkxNzA1BgNVBAMMLkV4cEdpZnRpYSBB
# enVyIFByb21pbGlhIE9wdGltaXplciBDb2RlIFNpZ25pbmcwHhcNMjYxMTMwMjMz
# ODEzWhcNMjkxMTMwMjM0ODEzWjA5MTcwNQYDVQQDDC5FeHBHaWZ0aWEgQXp1ciBQ
# cm9taWxpYSBPcHRpbWl6ZXIgQ29kZSBTaWduaW5nMIIBojANBgkqhkiG9w0BAQEF
# AAOCAY8AMIIBigKCAYEA8KT4NVMMBUB4gkhxtI8ANkk+rB+Mqce56xdTORHpXMp8
# W5rybaCwA3BFHfd1WIDEQ46jEO8bcMM2hgF8uZEl0+VZ7+VN0SqVHstR7aXvv6s5
# EfUO8yWiQloyCHKHhJtimB2liB+3IysWu16K8pF+Ohz8kN3ZuiVNjQkX2myeTHgN
# ZmuMNNV+68B5hojJsoHNP9bVBq1u4+QPzjFAwLySgPMXPJwmntRCnwrmts48/rJA
# vSKbrtHeASYCGlyUv9WyoJRHH66LDOelkTmIZaMDaKKbCyaEMIQd/y4C5GlDMTbW
# QqRhtTrNLYmeW2iIh1/LZWsOLW45XOsiFVtUet7jdhXXdXP6wYu2FxAsgPZW7xqi
# tLz2kRgDnv+PE+xxAwVl4IUWr3NBZ04Xg3PQFSud9V3dpz50poDgePi900gqw7XV
# W290/5MU2QVoOdFPHrdtL2fIHYOzDb3KvaJOWvyNiXRCqKG2jbVAbu/n+pbHRJYk
# b6xj6msie+4fFfOFsaOdAgMBAAGjRjBEMA4GA1UdDwEB/wQEAwIHgDATBgNVHSUE
# DDAKBggrBgEFBQcDAzAdBgNVHQ4EFgQUJoTZ/dN4TbIHYBhPpxJNQPWFEi0wDQYJ
# KoZIhvcNAQELBQADggGBAHm8UJcyZYj0+El8ZYFsgXQAAMJa/UBXPmoV54AzYZ49
# i6KqfzcJ7lv/VnLgBK2QI1V+6d1MG/dF/Aopx3m4VSl7HObPToko9GXstu/4vTe7
# v2NB+LoteijYUqZ4QpnZaFwt7XOsCTHacXkv1VV2mjhO1IIbMq4W5i2gO3I4PRDb
# aSj04B4dgbVtwoQ/XCU4KEO+L9L/wbzReg5I3XhBU10ZKt+/zStQK78Fb+7nkQxk
# Cp1Zpmr+g19qAeEX3kuHwdRib0MJ7cgfzTMn3WV+ebW0tV4sVJCljA5uy674rVUj
# SkGJDrwSl/rmiGjRzhmABkL4L6xDIJAgixMk0+t/tb8EddjmN3xBCy2LV7XdugDm
# OIL+Yzmq+KaWIxq2gxgjBhkhMHe0j0KMTKOOywtcXPZ0y4XYNicKbqoxouLFuiX0
# 7qsJ30BmyfidG2uhhFb7Chn7mMWkq7Iel96b1fo2PTO7Asei9sqqb787QJzqkL7l
# MwhWJMCeOup41EXo1TV7eDGCAn8wggJ7AgEBME0wOTE3MDUGA1UEAwwuRXhwR2lm
# dGlhIEF6dXIgUHJvbWlsaWEgT3B0aW1pemVyIENvZGUgU2lnbmluZwIQJK6WGtDK
# x7hH+j+rd0tfiDANBglghkgBZQMEAgEFAKCBhDAYBgorBgEEAYI3AgEMMQowCKAC
# gAChAoAAMBkGCSqGSIb3DQEJAzEMBgorBgEEAYI3AgEEMBwGCisGAQQBgjcCAQsx
# DjAMBgorBgEEAYI3AgEVMC8GCSqGSIb3DQEJBDEiBCDr9RzIWQR9a0BqMkQWBwbU
# qi4n3dqO/ZLk1N09LKxRqjANBgkqhkiG9w0BAQEFAASCAYCW15+VHifapkoU4T2Q
# Ite/fpuR2vOKH2vUQPkzuK3rrlMroGRHA8HdaFliXgngOdCPobluQ5N/ZT9wKlRq
# 64OTxpqkOAp8PT7J+OQQIJk84biDHLVewkr0Sa7suQMLO9nED/kwHlWXhXJCUDds
# 9otT8zdcQckN7mZ9A5n6z15nQgikqcOrOfq75OucOghEo5+szNwH3mQ0/NiMIe44
# pGCbNDopqUAwLfWEOM64vNbbZJnZTHLtVZVE/7if08NQd78d0DYdie6ruaT2ag2L
# n//SZusS49M7/mDPdHEaNe8OYoAJ6wQvDd+pysqauWhDY4stPJUTJRSBYZunpa6F
# myN67RTFh3cA43iQyhaL97e1TJXapZftpfbkZuTSs3pb4a4UjDyi5v6KCkiHfpBu
# xPqUx5i+IVVhTbPJ6+SiOQruAiar8b5ja3i1F8ZnnMPPVlVMIOFdJXQ4xXyEbGqW
# INjyAdFQ+x8LaHS7MJTzjSv0EZZ8YFgylFJcVF+BbLWBGXQ=
# SIG # End signature block
