# SINGULARITYOSINT - OSINT TOOL
# AUTHOR: Eliezer Carvalho
# License: GNU General Public License v3.0

function Banner() {
    Clear-Host
    $art = @"
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠖⠃⠀⠀⠀⡁⠀⠀⠀⠀⠀⠐⠆⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⢔⡤⠊⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠁⠀⠀⠘⠁⢀⠀⠀⠀⠀⢈⠓⠂⠠⡄⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣶⠿⠞⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠒⠁⠀⠠⡚⠁⢀⣙⣀⣈⡩⠬⢁⠀⢑⠶⠤⡆⠤⡀⠀⠀⠀⠀⠀⠀⢀⠴⢲⣋⣽⣷⠟⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⢠⠀⠀⣶⠃⠗⣡⣶⣮⣿⡿⠿⠿⢿⣿⣷⣶⣤⣤⠤⠴⠦⠬⣤⣤⠄⣉⠉⠝⢲⣿⡷⠻⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠁⡀⡸⠁⣰⣿⡿⠛⠋⣁⡀⠤⠤⢄⡀⠈⠛⢯⣿⣟⣾⣶⣶⣮⣭⣵⣾⣿⣟⠿⠉⢨⠖⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠀⢠⠳⡧⣻⡿⠋⢀⠒⠉⠀⠀⠀⠀⠀⠀⠉⠢⠀⠀⠙⠛⣻⣿⣿⣿⢿⣿⣿⠟⡱⠖⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢠⣧⠓⣾⣿⠁⠀⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⢦⣠⣾⣿⠿⣿⣿⣿⡿⣫⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠂⢃⣸⣿⠇⢠⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣴⣿⠟⢿⠁⠸⡿⣿⣯⡶⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢘⡄⠘⣿⣿⠀⠸⡀⠀⠀⠀⠀⠀⢀⣀⣴⣾⣿⡿⡟⡋⠐⡇⠀⢸⣿⣿⠃⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢡⠘⢰⣿⡿⡆⠀⣇⠀⣀⣠⣤⣶⣿⢷⢟⠻⠀⠈⠀⠀⠀⡇⠀⣼⣿⣿⠂⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠔⢀⡴⢯⣾⠟⡏⢀⣠⣿⣿⣿⣟⢟⡋⠅⠘⠉⠀⠀⠀⠀⢀⠀⠁⢠⣿⣟⠃⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠞⣻⣷⡿⢙⣩⣶⡿⠿⠛⠉⠑⢡⡁⠀⠀⠀⠀⠀⠀⢀⠔⠁⠀⣰⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣡⣾⣥⣾⢫⡦⠾⠛⠙⠉⠀⠀⢀⣀⠀⠈⠙⠓⠦⠤⠤⠀⠘⠁⢀⡤⣾⡿⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠔⣴⣾⣿⣿⢟⢝⠢⠃⢀⣤⢴⣾⣮⣷⣶⢿⣶⡤⣐⡀⠀⣠⣤⢶⣪⣿⣿⡿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⡀⣦⣾⡿⡛⠵⠺⢈⡠⠶⠿⠥⠥⡭⠉⠉⢱⡛⠻⠿⣿⣿⣿⣿⣿⠿⠿⠿⠟⠭⠛⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⢀⢴⠕⣋⠝⠕⠐⠀⠔⠉⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠉⠁⠁⠁⠁⠈⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢀⣠⠁⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
"@
    Write-Host $art -ForegroundColor Cyan
    Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor DarkMagenta
    Write-Host "║         S I N G U L A R I T Y  O S I N T                 ║" -ForegroundColor Magenta
    Write-Host "║         [ OSINT Information Gathering Tool ]             ║" -ForegroundColor White
    Write-Host "║         Author: Eliezer Carvalho  |  GPL v1.0            ║" -ForegroundColor DarkGray
    Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor DarkMagenta
    Write-Host ""
}

function Packet_Installer() {
    Write-Host "`nINSTALLING PYTHON3..." -ForegroundColor White
    winget install Python.Python.3 --silent
    Write-Host "`nINSTALLING PHP (XAMPP)..." -ForegroundColor White
    winget install ApacheFriends.Xampp.8.2 --silent
}

function Preferences() {
    $Language = Read-Host -Prompt "`nSELECT YOUR GUI DEFAULT LANGUAGE`n(1)ENGLISH`n(2)PORTUGUES`n(3)ESPANOL`n`n[#SINGULARITYOSINT#]-->"
    while ($Language -eq "") {
        $Language = Read-Host -Prompt "`nSELECT YOUR GUI DEFAULT LANGUAGE`n(1)ENGLISH`n(2)PORTUGUES`n(3)ESPANOL`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Language -eq 1) {
        '{
    "Language":{
        "Preference": "English"
    }
}' | Out-File -FilePath .\GUI\Language\Language.json -Encoding Ascii
        $mode = "ENGLISH"
    }
    elseif ($Language -eq 2) {
        '{
    "Language":{
        "Preference": "Portuguese"
    }
}' | Out-File -FilePath .\GUI\Language\Language.json -Encoding Ascii
        $mode = "PORTUGUES"
    }
    elseif ($Language -eq 3) {
        '{
    "Language":{
        "Preference": "Spanish"
    }
}' | Out-File -FilePath .\GUI\Language\Language.json -Encoding Ascii
        $mode = "ESPANOL"
    }
    Write-Host "`nGUI-LANGUAGE: $mode" -ForegroundColor Green

    $Color = Read-Host -Prompt "`nSELECT YOUR GUI DEFAULT THEME`n(1)LIGHT`n(2)DARK`n(3)HIGH-CONTRAST`n`n[#SINGULARITYOSINT#]-->"
    while ($Color -eq "") {
        $Color = Read-Host -Prompt "`nSELECT YOUR GUI DEFAULT THEME`n(1)LIGHT`n(2)DARK`n(3)HIGH-CONTRAST`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Color -eq 1) {
        '{
    "Color":{
        "Background": "Light"
    }
}' | Out-File -FilePath .\GUI\Theme\Mode.json -Encoding Ascii
        $mode = "LIGHT"
    }
    elseif ($Color -eq 2) {
        '{
    "Color":{
        "Background": "Dark"
    }
}' | Out-File -FilePath .\GUI\Theme\Mode.json -Encoding Ascii
        $mode = "DARK"
    }
    elseif ($Color -eq 3) {
        '{
    "Color":{
        "Background": "High-Contrast"
    }
}' | Out-File -FilePath .\GUI\Theme\Mode.json -Encoding Ascii
        $mode = "HIGH-CONTRAST"
    }
    Write-Host "`nGUI-THEME: $mode" -ForegroundColor Green
}

function Mail_Options() {
    $Opt = Read-Host -Prompt "`nWOULD YOU LIKE TO ENABLE EMAIL NOTIFICATIONS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    while ($Opt -eq "") {
        $Opt = Read-Host -Prompt "`nWOULD YOU LIKE TO ENABLE EMAIL NOTIFICATIONS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Opt -eq 1) {
        $Script:Status = "Enabled"
        $Script:Email = Read-Host -Prompt "`nINSERT YOUR SENDER EMAIL`n`n[#SINGULARITYOSINT#]-->"
        while ($Script:Email -eq "") {
            $Script:Email = Read-Host -Prompt "`nINSERT YOUR SENDER EMAIL`n`n[#SINGULARITYOSINT#]-->"
        }
        $Script:Password = Read-Host -Prompt "`nINSERT YOUR EMAIL PASSWORD`n`n[#SINGULARITYOSINT#]-->"
        while ($Script:Password -eq "") {
            $Script:Password = Read-Host -Prompt "`nINSERT YOUR EMAIL PASSWORD`n`n[#SINGULARITYOSINT#]-->"
        }
        $Script:Destination = Read-Host -Prompt "`nINSERT YOUR DESTINATION EMAIL`n`n[#SINGULARITYOSINT#]-->"
        while ($Script:Destination -eq "") {
            $Script:Destination = Read-Host -Prompt "`nINSERT YOUR DESTINATION EMAIL`n`n[#SINGULARITYOSINT#]-->"
        }
        $Script:Server = Read-Host -Prompt "`nINSERT YOUR SMTP SERVER (ex: smtp.gmail.com)`n`n[#SINGULARITYOSINT#]-->"
        while ($Script:Server -eq "") {
            $Script:Server = Read-Host -Prompt "`nINSERT YOUR SMTP SERVER`n`n[#SINGULARITYOSINT#]-->"
        }
        $Script:Port = Read-Host -Prompt "`nINSERT YOUR SMTP PORT (ex: 587)`n`n[#SINGULARITYOSINT#]-->"
        while ($Script:Port -eq "") {
            $Script:Port = Read-Host -Prompt "`nINSERT YOUR SMTP PORT`n`n[#SINGULARITYOSINT#]-->"
        }
    }
    elseif ($Opt -eq 2) {
        $Script:Status      = "Disabled"
        $Script:Email       = "None"
        $Script:Password    = "None"
        $Script:Destination = "None"
        $Script:Server      = "None"
        $Script:Port        = "None"
        Write-Host "`nSKIPPING..." -ForegroundColor Green
    }
    else {
        Mail_Options
    }
}

function Options() {
    $Script:Update_Password = Read-Host -Prompt "`nINSERT YOUR UPDATE PASSWORD`n`n[#SINGULARITYOSINT#]-->"
    while ($Script:Update_Password -eq "") {
        $Script:Update_Password = Read-Host -Prompt "`nINSERT YOUR UPDATE PASSWORD`n`n[#SINGULARITYOSINT#]-->"
    }
    $Script:Api = Read-Host -Prompt "`nINSERT YOUR WHOIS API KEY (LEAVE EMPTY IF YOU DON'T HAVE ONE)`n`n[#SINGULARITYOSINT#]-->"
    if ($Script:Api -eq "") {
        $Script:Api = "None"
    }
    $Script:Proxy_List = Read-Host -Prompt "`nINSERT YOUR PROXY LIST PATH (LEAVE EMPTY FOR DEFAULT)`n`n[#SINGULARITYOSINT#]-->"
    if ($Script:Proxy_List -eq "") {
        $Script:Proxy_List = "Proxies/Proxy_list.txt"
    }
    $Log_Session = Read-Host -Prompt "`nWOULD YOU LIKE TO SAVE YOUR LOG SESSIONS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    while ($Log_Session -eq "") {
        $Log_Session = Read-Host -Prompt "`nWOULD YOU LIKE TO SAVE YOUR LOG SESSIONS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Log_Session -eq 1) { $Script:Log_Session = "True" }
    elseif ($Log_Session -eq 2) { $Script:Log_Session = "False" }

    $Token = Read-Host -Prompt "`nWOULD YOU LIKE TO ACCESS YOUR DATABASE FROM OTHER DEVICES ON THE SAME NETWORK? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    if ($Token -eq 1) { $Script:Token = "True" }
    elseif ($Token -eq 2) { $Script:Token = "False" }

    $Access = Read-Host -Prompt "`nWOULD YOU LIKE TO ENABLE DATABASE LOGIN CREDENTIALS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    while ($Access -eq "") {
        $Access = Read-Host -Prompt "`nWOULD YOU LIKE TO ENABLE DATABASE LOGIN CREDENTIALS? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Access -eq 1) { $Script:Access = "True" }
    elseif ($Access -eq 2) { $Script:Access = "False" }

    if ($Script:Access -eq "True") {
        '{
    "Database":{
        "Status": "Active"
    }
}' | Out-File -FilePath .\GUI\Credentials\Login.json -Encoding Ascii
        '{
    "Users":[
        {
            "Username": "Admin",
            "Password": "Singularity123"
        }
    ]
}' | Out-File -FilePath .\GUI\Credentials\Users.json -Encoding Ascii
        Write-Host "`nYOUR DEFAULT CREDENTIALS ARE:`nUSERNAME: Admin`nPASSWORD: Singularity123" -ForegroundColor Green
    }
    elseif ($Script:Access -eq "False") {
        '{
    "Database":{
        "Status": "Deactive"
    }
}' | Out-File -FilePath .\GUI\Credentials\Login.json -Encoding Ascii
        '{
    "Users":[
        {
            "Username": "None",
            "Password": "None"
        }
    ]
}' | Out-File -FilePath .\GUI\Credentials\Users.json -Encoding Ascii
    }

    $Lang = Read-Host -Prompt "`nSELECT YOUR CLI DEFAULT LANGUAGE`n(1)ENGLISH`n(2)PORTUGUES`n(3)ESPANOL`n`n[#SINGULARITYOSINT#]-->"
    while ($Lang -eq "") {
        $Lang = Read-Host -Prompt "`nSELECT YOUR CLI DEFAULT LANGUAGE`n(1)ENGLISH`n(2)PORTUGUES`n(3)ESPANOL`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($Lang -eq 1)     { $Script:Cli = "english";    $Script:LangMode = "ENGLISH" }
    elseif ($Lang -eq 2) { $Script:Cli = "portuguese"; $Script:LangMode = "PORTUGUES" }
    elseif ($Lang -eq 3) { $Script:Cli = "spanish";    $Script:LangMode = "ESPANOL" }
    Write-Host "`nCLI-LANGUAGE: $Script:LangMode" -ForegroundColor Green

    $DateFormat = Read-Host -Prompt "`nSELECT YOUR DATE FORMAT`n(1)EUROPE (DD/MM/YY)`n(2)AMERICA/USA (MM/DD/YY)`n(3)ASIA (YY/MM/DD)`n`n[#SINGULARITYOSINT#]-->"
    while ($DateFormat -eq "") {
        $DateFormat = Read-Host -Prompt "`nSELECT YOUR DATE FORMAT`n(1)EUROPE (DD/MM/YY)`n(2)AMERICA/USA (MM/DD/YY)`n(3)ASIA (YY/MM/DD)`n`n[#SINGULARITYOSINT#]-->"
    }
    if ($DateFormat -eq 1)     { $Script:Date = "eu"; $Script:DateMode = "EUROPE(EU)" }
    elseif ($DateFormat -eq 2) { $Script:Date = "us"; $Script:DateMode = "AMERICA(US)" }
    elseif ($DateFormat -eq 3) { $Script:Date = "as"; $Script:DateMode = "ASIA(AS)" }
    Write-Host "`nDATE-FORMAT: $Script:DateMode" -ForegroundColor Green

    Preferences

    Write-Host "`nCREATING CONFIGURATION FILE..." -ForegroundColor Cyan
    ";THIS FILE HAS BEEN GENERATED BY SINGULARITYOSINT INSTALLER"         | Out-File -FilePath .\Configuration\Configuration.ini -Encoding Ascii
    ";CHANGE THESE VALUES IF YOU WANT TO UPDATE YOUR SETTINGS"      | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ";DO NOT CHANGE THE PARAMETER NAMES"                            | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ""                                                               | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "[Smtp]"                                                         | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "status = $Script:Status"                                        | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "email = $Script:Email"                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "password = $Script:Password"                                    | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "destination = $Script:Destination"                              | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "server = $Script:Server"                                        | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "port = $Script:Port"                                            | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ""                                                               | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "[Settings]"                                                     | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "password = $Script:Update_Password"                             | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "api_key = $Script:Api"                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "proxy_list = $Script:Proxy_List"                                | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "show_logs = $Script:Log_Session"                                | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "database = $Script:Token"                                       | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "language = $Script:Cli"                                         | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "date_format = $Script:Date"                                     | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
}

function AutoInstaller() {
    Write-Host "`nAUTO-INSTALLER MODE..." -ForegroundColor Green
    Packet_Installer
    Write-Host "`nCREATING CONFIGURATION FILES..." -ForegroundColor Cyan
    Start-Sleep -Seconds 3
    '{
    "Database":{
        "Status": "Deactive"
    }
}' | Out-File -FilePath .\GUI\Credentials\Login.json -Encoding Ascii
    '{
    "Users":[
        {
            "Username": "None",
            "Password": "None"
        }
    ]
}' | Out-File -FilePath .\GUI\Credentials\Users.json -Encoding Ascii
    '{
    "Language":{
        "Preference": "English"
    }
}' | Out-File -FilePath .\GUI\Language\Language.json -Encoding Ascii
    '{
    "Color":{
        "Background": "Dark"
    }
}' | Out-File -FilePath .\GUI\Theme\Mode.json -Encoding Ascii
    ";THIS FILE HAS BEEN GENERATED BY SINGULARITYOSINT INSTALLER"    | Out-File -FilePath .\Configuration\Configuration.ini -Encoding Ascii
    ";CHANGE THESE VALUES IF YOU WANT TO UPDATE YOUR SETTINGS" | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ";DO NOT CHANGE THE PARAMETER NAMES"                       | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ""                                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "[Smtp]"                                                    | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "status = Disabled"                                         | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "email = None"                                              | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "password = None"                                           | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "destination = None"                                        | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "server = None"                                             | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "port = None"                                               | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    ""                                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "[Settings]"                                                | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "password = Singularity"                                         | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "api_key = None"                                            | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "proxy_list = Proxies/Proxy_list.txt"                       | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "show_logs = False"                                         | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "database = False"                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "language = english"                                        | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii
    "date_format = eu"                                          | Out-File -FilePath .\Configuration\Configuration.ini -Append -Encoding Ascii

    Write-Host "`nEMAIL-SERVER:    DISABLED"   -ForegroundColor Green
    Write-Host "SHOW-LOGS:       FALSE"        -ForegroundColor Green
    Write-Host "UPDATE-PASSWORD: Singularity"       -ForegroundColor Green
    Write-Host "API-KEY:         None"         -ForegroundColor Green
    Write-Host "PROXIES:         DEFAULT"      -ForegroundColor Green
    Write-Host "CLI-LANGUAGE:    ENGLISH"      -ForegroundColor Green
    Write-Host "GUI-LANGUAGE:    ENGLISH"      -ForegroundColor Green
    Write-Host "GUI-THEME:       DARK"         -ForegroundColor Green
    Write-Host "DATE-FORMAT:     EUROPE(EU)"   -ForegroundColor Green
}

function installer() {
    Write-Host "`nWELCOME TO THE SINGULARITYOSINT INSTALLATION MANAGER" -ForegroundColor Cyan
    $DECISION = Read-Host -Prompt "`nWOULD YOU LIKE TO BEGIN? (1)YES (2)NO`n`n[#SINGULARITYOSINT#]-->"
    if ($DECISION -eq 1) {
        $DECISION2 = Read-Host -Prompt "`nWOULD YOU LIKE TO SET`n(1)MANUAL INSTALLATION`n(2)AUTO INSTALLATION`n`n[#SINGULARITYOSINT#]-->"
        if ($DECISION2 -eq 1) {
            Packet_Installer
            Mail_Options
            Options
        }
        else {
            AutoInstaller
        }
        Write-Host "`nINSTALLING PYTHON REQUIREMENTS..." -ForegroundColor Cyan
        Start-Process -FilePath .\Win_File\Req.cmd -Wait
        Write-Host "`n[+] SINGULARITYOSINT INSTALLED SUCCESSFULLY [+]" -ForegroundColor Green
        Write-Host "`nTHANK YOU FOR INSTALLING SINGULARITYOSINT`n" -ForegroundColor Green
    }
    else {
        Write-Host "`nINSTALLATION INTERRUPTED. EXIT..." -ForegroundColor Green
        Exit-PSSession
    }
}

Banner
installer
Exit-PSSession
