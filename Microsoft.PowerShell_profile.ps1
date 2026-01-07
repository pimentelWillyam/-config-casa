# ------------------------------
# Terminal Icons
# ------------------------------
Import-Module -Name Terminal-Icons

# PSReadLine apenas no ConsoleHost
if ($host.Name -eq 'ConsoleHost') {
    Import-Module PSReadLine
}

# ------------------------------
# OH MY POSH (com proteção contra erro)
# ------------------------------
$OMP = "$env:LOCALAPPDATA\Programs\oh-my-posh\bin\oh-my-posh.exe"

if (Test-Path $OMP) {
    & $OMP init pwsh --config "$env:LOCALAPPDATA\oh-my-posh\themes\dracula.omp.json" | Invoke-Expression
} else {
    Write-Host "[Aviso] oh-my-posh.exe não encontrado. Ignorando inicialização." -ForegroundColor Yellow
}


$npmGlobal = "$env:APPDATA\npm"
if ((Test-Path $npmGlobal -PathType Container) -and ($env:PATH -notlike "*$npmGlobal*")) {
    $env:PATH = "$npmGlobal;$env:PATH"
}


# ------------------------------
# SYSTEM INFO
# ------------------------------
function Show-SystemInfo {
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor
    $gpu = Get-CimInstance Win32_VideoController | Select-Object -First 1
    $ram = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    $ramFree = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    $ramUsed = [math]::Round($ram - $ramFree, 2)
    $disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    $diskFree = [math]::Round($disk.FreeSpace / 1GB, 2)
    $diskTotal = [math]::Round($disk.Size / 1GB, 2)
    $diskUsed = [math]::Round($diskTotal - $diskFree, 2)

    $hostname = $env:COMPUTERNAME
    $user = $env:USERNAME
    $shell = "PowerShell $($PSVersionTable.PSVersion.ToString())"


    Write-Host "      ,-'""`-," -ForegroundColor Cyan               
    Write-Host "    ,'        `." -ForegroundColor Cyan             
    Write-Host "   /    _,,,_   \" -ForegroundColor Cyan            
    Write-Host "  /   ,'  |  `\/\\" -ForegroundColor Cyan           
    Write-Host " /   /,--' `--.  '" -ForegroundColor Cyan           
    Write-Host " |   /      ___\_" -ForegroundColor Cyan            
    Write-Host " |  | /  ______|" -ForegroundColor Cyan             
    Write-Host " |  | |  |_' \'|" -ForegroundColor Cyan             
    Write-Host " \ ,' (   _) -`|" -ForegroundColor Cyan             
    Write-Host "  '--- \ '-.-- /" -ForegroundColor Cyan             
    Write-Host " ______/`--'--<" -ForegroundColor Cyan              
    Write-Host " |    |`-.  ,;/``--._" -ForegroundColor Cyan        
    Write-Host " |    |-. _///     ,'`\" -ForegroundColor Cyan      
    Write-Host " |    |`-Y;'/     /  ,-'\" -ForegroundColor Cyan    
    Write-Host " |    | // <_    / ,'  ,-'\" -ForegroundColor Cyan  
    Write-Host " '----'// -- `-./,' ,-'  \/" -ForegroundColor Cyan  
    Write-Host "  |   //[==]     \,' \_.,-\" -ForegroundColor Cyan  
    Write-Host "  |  //      `  -- | \__.,-'" -ForegroundColor Cyan 
    Write-Host "    // -[==]_      |   ____\" -ForegroundColor Cyan 
    Write-Host "   //          `-- |--' |   \" -ForegroundColor Cyan


    Write-Host "  $user@$hostname" -ForegroundColor Green
    Write-Host "  ─────────────────────" -ForegroundColor DarkGray
    Write-Host "  OS      " -NoNewline -ForegroundColor Yellow; Write-Host "$($os.Caption) $($os.OSArchitecture)" -ForegroundColor White
    Write-Host "  Host    " -NoNewline -ForegroundColor Yellow; Write-Host "$($os.CSDVersion)" -ForegroundColor White
    Write-Host "  Kernel  " -NoNewline -ForegroundColor Yellow; Write-Host "$($os.Version)" -ForegroundColor White
    Write-Host "  ─────────────────────" -ForegroundColor DarkGray
    Write-Host "  CPU     " -NoNewline -ForegroundColor Yellow; Write-Host "$($cpu.Name.Trim())" -ForegroundColor White
    Write-Host "  GPU     " -NoNewline -ForegroundColor Yellow; Write-Host "$($gpu.Name)" -ForegroundColor White
    Write-Host "  ─────────────────────" -ForegroundColor DarkGray
    Write-Host "  Memory  " -NoNewline -ForegroundColor Yellow; Write-Host "${ramUsed}GB / ${ram}GB" -ForegroundColor White
    Write-Host "  Disk    " -NoNewline -ForegroundColor Yellow; Write-Host "${diskUsed}GB / ${diskTotal}GB" -ForegroundColor White
    Write-Host "  ─────────────────────" -ForegroundColor DarkGray
    Write-Host "  Shell   " -NoNewline -ForegroundColor Yellow; Write-Host "$shell" -ForegroundColor White
    Write-Host "  Yarn    " -NoNewline -ForegroundColor Yellow; Write-Host "$(yarn --version 2>$null)" -ForegroundColor White
    Write-Host "  Node    " -NoNewline -ForegroundColor Yellow; Write-Host "$(node --version 2>$null)" -ForegroundColor White
    Write-Host "  Java    " -NoNewline -ForegroundColor Yellow; Write-Host "$(java -version 2>&1 | Select-Object -First 1)" -ForegroundColor White
    Write-Host ""
}

Show-SystemInfo

if (Test-Path "C:\Users\pimen\.jabba\jabba.ps1") { . "C:\Users\pimen\.jabba\jabba.ps1" }

function android {
    emulator -avd pixel_5

}

function download-youtube {
    & "E:\tools\yt-dlp.exe" `
        -P "E:\Mídia\Youtube" `
        -o "%(uploader)s/%(playlist,title)s/%(title)s [%(id)s].%(ext)s" `
        -f "bv*+ba/best" `
        --merge-output-format mp4 `
        --windows-filenames `
        --write-subs `
        --write-auto-subs `
        --sub-langs "en,pt,pt-BR" `
        --convert-subs srt `
        --embed-subs `
        --write-thumbnail `
        --embed-thumbnail `
        --ignore-errors `
        --retries 10 `
        --fragment-retries 10 `
        --sleep-interval 3 `
        --max-sleep-interval 8 `
        --concurrent-fragments 1 `
        @args
}


