# opencode SEO Plugin — Windows Installer
# 安装 SEO skills 到 opencode 全局配置目录，并注册 JS 插件

$ErrorActionPreference = "Stop"
$PluginRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$OpencodeDir = "$env:USERPROFILE\.config\opencode"
$SkillDir = "$OpencodeDir\skills"
$PluginDir = "$OpencodeDir\plugins"
$ScriptTarget = "$OpencodeDir\seo-scripts"

Write-Host "Installing opencode SEO Plugin..." -ForegroundColor Cyan

# 1. 创建目标目录
@($SkillDir, $PluginDir, $ScriptTarget) | ForEach-Object {
    if (-not (Test-Path -LiteralPath $_)) {
        New-Item -ItemType Directory -Path $_ -Force | Out-Null
    }
}

# 2. 安装 skills → ~/.config/opencode/skills/
Write-Host "  Installing skills..." -ForegroundColor Yellow
$skills = Get-ChildItem -LiteralPath "$PluginRoot\skills" -Directory
foreach ($skill in $skills) {
    $target = "$SkillDir\$($skill.Name)"
    if (Test-Path -LiteralPath $target) {
        Remove-Item -Path $target -Recurse -Force
    }
    Copy-Item -Path $skill.FullName -Destination $SkillDir -Recurse -Force
    Write-Host "    ✓ $($skill.Name)" -ForegroundColor Green
}

# 3. 安装 JS 插件 → ~/.config/opencode/plugins/seo.js
$PluginFile = "$PluginDir\seo.js"
if (Test-Path -LiteralPath "$PluginRoot\plugins\seo.js") {
    Copy-Item -Path "$PluginRoot\plugins\seo.js" -Destination $PluginFile -Force
    Write-Host "  ✓ Plugin registered: $PluginFile" -ForegroundColor Green
}

# 4. 安装 Python 脚本 → ~/.config/opencode/seo-scripts/
Write-Host "  Installing scripts..." -ForegroundColor Yellow
Copy-Item -Path "$PluginRoot\scripts\*" -Destination $ScriptTarget -Recurse -Force
Write-Host "  ✓ Scripts installed: $ScriptTarget" -ForegroundColor Green

# 5. 安装 schema / data 参考文件
$dataDirs = @{src="schema"; dst="seo-schema"}, @{src="data"; dst="seo-data"}
foreach ($item in $dataDirs) {
    $src = "$PluginRoot\$($item.src)"
    $dst = "$OpencodeDir\$($item.dst)"
    if (Test-Path -LiteralPath $src) {
        if (-not (Test-Path -LiteralPath $dst)) {
            New-Item -ItemType Directory -Path $dst -Force | Out-Null
        }
        Copy-Item -Path "$src\*" -Destination $dst -Recurse -Force
        Write-Host "  ✓ $($item.dst)" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "opencode SEO Plugin installed!" -ForegroundColor Green
Write-Host ""
Write-Host "Usage: 'seo audit <url>' or 'seo technical <url>'" -ForegroundColor Cyan
Write-Host "Scripts path:  %USERPROFILE%\.config\opencode\seo-scripts\" -ForegroundColor Cyan
Write-Host "Env variable:  %SEO_SCRIPTS% (after restart)" -ForegroundColor Cyan
