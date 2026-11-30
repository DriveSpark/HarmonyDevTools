param(
  [switch]$Release,
  [string]$DevEcoHome = $(if ($env:DEVECO_HOME) { $env:DEVECO_HOME } else { 'C:\Program Files\Huawei\DevEco Studio' })
)
$ErrorActionPreference = 'Stop'
$previous = @{}
Push-Location -LiteralPath $PSScriptRoot
try {
  foreach ($name in 'DEVECO_HOME', 'DEVECO_SDK_HOME', 'JAVA_HOME', 'NODE_HOME', 'Path') {
    $previous[$name] = [Environment]::GetEnvironmentVariable($name)
  }
  $env:DEVECO_HOME = $DevEcoHome
  $env:DEVECO_SDK_HOME = Join-Path $DevEcoHome 'sdk'
  $env:JAVA_HOME = Join-Path $DevEcoHome 'jbr'
  $env:NODE_HOME = Join-Path $DevEcoHome 'tools/node'
  $env:Path = "$DevEcoHome\tools\hvigor\bin;$DevEcoHome\tools\ohpm\bin;$env:NODE_HOME;$env:JAVA_HOME\bin;$env:Path"
  $productName = if ($Release) { 'default' } else { 'withTools' }
  $buildMode = if ($Release) { 'release' } else { 'debug' }
  & (Join-Path $DevEcoHome 'tools/ohpm/bin/ohpm.bat') install --all
  if ($LASTEXITCODE -ne 0) { throw "ohpm install failed ($LASTEXITCODE)" }
  & (Join-Path $env:NODE_HOME 'node.exe') (Join-Path $DevEcoHome 'tools/hvigor/bin/hvigorw.js') --mode project -p "product=$productName" -p "module=entry@$productName" -p "buildMode=$buildMode" assembleHapSeq --no-daemon
  if ($LASTEXITCODE -ne 0) { throw "assembleHapSeq failed ($LASTEXITCODE)" }
  (Get-Item -LiteralPath "entry/build/$productName/outputs/$productName/entry-$productName-unsigned.hap").FullName
} finally {
  Pop-Location
  foreach ($name in $previous.Keys) { [Environment]::SetEnvironmentVariable($name, $previous[$name]) }
}
