# Updated S-609 2027-01-01 (Claude Sonnet 5.6): list of deleted users with a restore button; PcVersion 48.
# Updated S-607 2027-01-01 (Claude Sonnet 5.6): "update NOVA" opens a choice: optional or required (from next open / 1 day / 3 days), cancel; PcVersion 47.
# Updated S-605 2026-12-31 (Claude Opus 5.6, project "NOVA"): the network address of the last connection is kept per device and shown also when NOVA is closed (Roni).
# Updated S-604 2026-12-31 (Claude Opus 5.6, project "NOVA"): "last seen" and version also come from the relay's 30-day device list, not only from the last 12 h of messages.
# Updated S-602 2026-12-27 (Claude Opus 5.6, project "NOVA"): button "searches not found" and its window removed (Roni).
# Updated S-601 2026-12-27 (Claude Sonnet 5.6, project "NOVA"): provider load counts each subscription line once; codes sharing a line are marked.
# Updated S-554 2026-12-14 (Claude Sonnet 5.5, thread "אין תגובה מהשרת באדמין"): the subscription check says the real reason (expired / wrong password / no answer), 4 checks at a time with one retry, the device state on its own line; PcVersion 40.
# Updated S-553 2026-12-14 (Claude): account expiry also as a number of days or an exact date, and it can be set when creating a user; PcVersion 39.
# Updated S-551 2026-12-13 (Claude Sonnet 5.5, thread "איך מעדכנים שם שרת בנובה"): the "שנה משתמש וסיסמה" window also edits the server of one user (empty user / password = unchanged); PcVersion 38.
# Updated S-550 2026-12-13 (Claude Sonnet 5.5, thread "איך מעדכנים שם שרת בנובה"): button "החלף שרת לכולם" (server + provider user + password for every code, and the default for new users); PcVersion 37.
# Updated S-541 2026-12-12 (Claude Sonnet 5.5, thread "Auto-update NOVA Admin to latest version"): Roni: Admin updates itself silently (no card), message after; NOVA-Admin.cmd fetches the newest script first and falls back to .bak; PcVersion 35.
# Updated S-499 2026-11-25 (Claude Sonnet 5.5, thread "NOVA - בדיקת לוגים"): FIX window did not open (duplicate x:Name BUpdate from S-498 -> BUpdateUser); button "העתק את כל היומנים" at the top of the crash logs; PcVersion 33.
# Updated S-498 2026-11-24 (Claude Sonnet 5.5, thread "NOVA - בדיקת לוגים"): buttons "update NOVA" (one user) and "update everyone"; PcVersion 32.
# Updated S-470 2026-11-19 (Claude Sonnet 5.5, thread "NOVA YouTube + freeze"): crash logs button "השווה sid" (Favourites vs World per channel); PcVersion 29.
# Updated S-474 2026-11-20 (Claude Sonnet 5.5, thread "NOVA logs Technicolor"): every crash / BACK-timing / player-drop log is also written to access\crash_report.txt so Claude can read it directly; keeps 200 logs instead of 30; PcVersion 30.
# Updated S-401 2026-11-14 (Claude Sonnet 5.5, thread "בדוק מצב אחרון ופתח שיחה"): status bar lists every open device with its user (code) and watching / open; PcVersion 27; a deleted / renamed user never lends its old name to a device.
# Updated S-400 2026-11-14 (Claude Sonnet 5.5, thread "בדוק מצב אחרון ופתח שיחה"): ROOT CAUSE of "device not linked to a code": Admin-Key did $script:salt = $salt, and PowerShell variables are case-insensitive, so it overwrote the tag SALT ($Salt) with the 16-byte admin salt after unlock; every Code-Tag / Cmd-Topic / rule / restart then used the wrong salt and no relay device matched any user. Renamed the constant to $NovaSalt and dropped the stray assignment; PcVersion stays 26.
# Updated S-391 2026-11-14 (Claude Sonnet 5.5, thread "בדוק מצב אחרון ופתח שיחה"): approve / block per device (button on the code card); the shared alert counts only devices without a rule.
# Updated S-390 2026-11-14 (Claude Sonnet 5.5, thread "בדוק מצב אחרון ופתח שיחה"): several devices on one code listed one per line (model, internal IP, device id) with a same-network note; PcVersion 19.
# Updated S-386 2026-11-12 (Claude Sonnet 5.5, thread "מגבר חדש באנדרואיד"): UTF-8 BOM restored, PcVersion 18.
# Updated S-348 2026-11-08 (Claude Sonnet 5.5, thread "סגור שיחה קודמת, קרא handoff והמשך"): IP and model of every open device on each user row; PcVersion 16.
# ─────────────────────────────────────────────────────────────────────────────
# Updated S-289 2026-11-05 (Claude, thread "Continue NOVA: SWITCH-ACCOUNT, S-289"): a failed server check shows its exact reason (timeout, HTTP code, address not found...).
# SUPER NOVA Admin (PC) · S-154 · 2026-10-29
# Signed: Claude Opus 5.5 · project "SUPER NOVA" · thread "קרא MD והמשך"
# Updated S-480 2026-11-20 (Claude Sonnet 5.5, thread "NOVA logs Technicolor"): crash_report.txt is written at every start (it was created only after a new log), PcVersion 31.
# Updated S-336 2026-11-08 (Claude Sonnet 5.5, thread "NOVA Admin real time"): reads the relay /state list (one source of truth); PcVersion 15.
# Updated S-269 2026-11-05 (Claude Sonnet 5.5, thread "Fix NOVA Admin phone sync"): same as the phone Admin: connection bar (relay + shared list with the time), no answer keeps the last state, shared list re-read every 3 minutes, presence window 8 minutes; PcVersion 13.
# Updated S-179 2026-11-01 (Claude Opus 5.5, thread "מסך הבית רחב"): "מצב קל" next to a device that runs NOVA in weak device mode; PcVersion 12.
# What: Roni: the PC admin window always has everything the phone NOVA-Admin app has (CLAUDE.md rule S-154).
#       Rewritten from S-018..S-098 to the phone's model (admin/AdminModel.kt, AdminData.kt, NovaCrypto.kt,
#       NovaRemote.kt, InstallLog.kt, CrashWatch.kt):
#       - admin.enc in nova-access is the one list (read-merge-write, newest "mod" wins, nothing of the phone is lost),
#         then codes.json exactly like the phone (sealed entry "d" + end date "x").
#       - 4-digit codes (S-109), invite text word for word like the phone (S-149e).
#       - live status from each user's server, devices from the TVs' own presence (ntfy.sh, S-140/S-147),
#         install journey kept on this PC (access\installs.json, S-151), crash logs (S-137).
#       - per user: WhatsApp / mail / copy invite, screen message (S-093), remote restart (S-137), rename (S-055),
#         change login + new code (S-088), end date (S-077), admin code (S-098), show-details code (S-057),
#         shared-code notice (S-146), install reminder (S-151), switch off / on / delete.
#       - updates itself: version.json "adminPc" in nova-access (NOVA-Admin-PC.ps1).
#       Secrets: GitHub key and sync password stay DPAPI-encrypted on this PC (access\github.key, access\sync.key).
#       Server passwords live only inside the sealed entries and are opened in memory only; never logged.
# Updated S-167 2026-10-30 (Claude Opus 5.5, thread "קרא handoff 172"): "🗑 מחק הכול" in the message log, like the phone.
# Updated S-166 2026-10-29 (Claude Opus 5.5, thread "קרא handoff 170"): "🗑 מחק" per message in the message log (also cancels it on screens that did not show it yet), like the phone.
# Updated S-165 2026-10-29 (Claude Opus 5.5, thread "קרא handoff 170"): "⬆ בדוק עדכון" button in the top bar (like Settings on the phone).
# Updated S-164 2026-10-29 (Claude Opus 5.5, thread "קרא handoff 170"): checks for a new version every 10 minutes while open (not only at start), restarts only when idle and no dialog is open; version shown in the title.
# Updated S-162 2026-10-29 (Claude Opus 5.5, thread "קרא handoff 168"): invite + reminder explain the install pop-ups (install anyway), like Admin on the phone.
# Updated S-160 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): reads / writes Roni's Cloudflare relay AND ntfy.sh (old NOVA versions), like Admin 240.
# Updated S-159 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): presence window 25 minutes, "x" = NOVA closed (ntfy.sh 250 messages a day per home).
# Updated S-158 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): message log + receipts (shown / closed), like Admin 236 on the phone.
# Updated S-155 2026-10-29 (Claude Opus 5.5, thread "קרא MD והמשך"): install journey shared with the phone (admin.enc inv / invVia / inst).
# Updated S-156 2026-10-29 (Claude Opus 5.5, thread "קרא md המשך"): "טופל" button per crash log, like the phone (crashes.json "handled").
# Start: double-click C:\Projects\Streamer\NOVA-Admin.cmd (also makes a desktop shortcut "NOVA Admin").
# ─────────────────────────────────────────────────────────────────────────────
$PcVersion = 48   # S-609: list of deleted users with restore; was 47   # S-607: optional / required NOVA update; was 46   # S-605: network address of the last connection; was 45   # S-604: last seen / version from the relay's 30-day device list; was 44   # S-602: "searches not found" button removed; was 43   # S-601: one count per provider line, shared lines marked; was 42   # S-563: suggest a translation; S-562: searches that found nothing + search words; was 41   # S-555: 'disabled' in an unrelated error page is not a disabled subscription; was 40   # S-554: real subscription reason, separate device line; was 39   # S-553: custom expiry (days or date), also in new user; was 38   # S-551: server field in the user window; was 37   # S-550: button 'החלף שרת לכולם'; was 36   # S-543: "crash" wording only for real crashes / freezes; was 35   # S-541: silent self-update with a message after the restart; was 34   # S-499: fixed duplicate x:Name BUpdate (window did not open); copy-all-logs button moved to the top; was 32   # S-480: crash_report.txt written at start; was 30   # S-470: button '🔎 השווה sid' in the crash logs (Favourites vs World); was 28   # S-401: button '⏹ סגור את NOVA אצלו' (close command, no reopen); was 27   # S-399: "📡 כל המכשירים" = every device the relay knows, live, mapped or not; was 25 in S-398: hotfix, idleDevs / orphans initialised (window failed to open: Cannot index into a null array); was 24 in S-397: status shows the age of an old report, 'not watching' written out; was 23 in S-396: update = a card (new version number, update now / later), no silent update; was 22 in S-395: admin code = no alert / no approve-block, every device with watching / open / idle / closed / blocked + last report age; was 21 in S-394: a code with 2+ devices lists every device seen in 24 h (active / watching / idle / closed); was 20 in S-393: delete-all buttons on top of the log dialogs; devices open on a code missing from the list shown in the status line; was 19 in S-390: several devices on one code listed one per line with model, internal IP, short id and same-network note; was 18 in S-386: UTF-8 BOM restored (without it Windows PowerShell read the Hebrew as ANSI and the window never opened since v16); was 17 in S-385: screens at once per code; was 16 in S-348: IP and model on every user row; was 15 in S-336 (relay /state)
$ErrorActionPreference = 'Stop'
$root      = 'C:\Projects\Streamer\access'
$keyFile   = Join-Path $root 'github.key'
$syncFile  = Join-Path $root 'sync.key'
$cacheFile = Join-Path $root 'cache.dat'
$instFile  = Join-Path $root 'installs.json'
$crashFile = Join-Path $root 'crashes.json'
$errFile   = Join-Path $root 'admin_error.txt'
$Repo      = 'mailroni-cell/nova-access'
$DefaultLink = 'https://github.com/mailroni-cell/nova-access/raw/main/NOVA.apk'
$NovaSalt  = 'bba7c8a8ffec56841421c28c'   # same as NovaRemote.kt (TV + phone)
$utf8      = New-Object Text.UTF8Encoding($false)
New-Item -ItemType Directory -Force -Path $root | Out-Null

try {
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Net.Http, Microsoft.VisualBasic
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::DefaultConnectionLimit = 8   # S-554: PowerShell 5.1 allows only 2 per server, waiting checks timed out

# ── small helpers ────────────────────────────────────────────────────────────
function Now-S { [DateTimeOffset]::UtcNow.ToUnixTimeSeconds() }
function Now-Ms { [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() }
function Day($s) { [DateTimeOffset]::FromUnixTimeSeconds([int64]$s).ToLocalTime().ToString('dd/MM/yyyy') }
function When($s) {
    $d = [DateTimeOffset]::FromUnixTimeSeconds([int64]$s).ToLocalTime()
    $p = if ($d.ToString('dd/MM') -eq (Get-Date).ToString('dd/MM')) { 'היום' } else { $d.ToString('dd/MM') }
    return $p + ' ' + $d.ToString('HH:mm')
}
function Has($o, $n) { return ($null -ne $o -and $null -ne $o.PSObject.Properties[$n]) }
function Prop($o, $n, $def) { if ((Has $o $n) -and $null -ne $o.$n) { return $o.$n }; return $def }
function Set-P($o, $n, $v) { if (Has $o $n) { $o.$n = $v } else { $o | Add-Member -NotePropertyName $n -NotePropertyValue $v } }
function Read-Text($p) { if (Test-Path $p) { return [IO.File]::ReadAllText($p, $utf8) }; return $null }
function Write-Text($p, $t) { [IO.File]::WriteAllText($p, $t, $utf8) }
function Protect($t) { if (-not $t) { return '' }; return (ConvertTo-SecureString $t -AsPlainText -Force | ConvertFrom-SecureString) }
function Unprotect($t) {
    if (-not $t) { return '' }
    $s = ConvertTo-SecureString $t.Trim()
    return [Runtime.InteropServices.Marshal]::PtrToStringBSTR([Runtime.InteropServices.Marshal]::SecureStringToBSTR($s))
}
function Get-Key { if (Test-Path $keyFile) { return (Unprotect (Get-Content $keyFile -Raw)) }; return $null }
function Get-Sync { if (Test-Path $syncFile) { return (Unprotect (Get-Content $syncFile -Raw)) }; return $null }
function Hex($bytes) { return -join ($bytes | ForEach-Object { $_.ToString('x2') }) }
function Sha($s) { return Hex ([Security.Cryptography.SHA256]::Create().ComputeHash($utf8.GetBytes($s))) }
function Js($s) { return ($s | ConvertTo-Json -Compress) }

# ── crypto: byte for byte like NovaCrypto.kt ─────────────────────────────────
function Normalize($c) { return (($c.ToUpper()) -replace '[^A-Z0-9]', '') }
function IdOf($code) { return Sha ('id:' + $code) }
function Pbkdf2($pw, [byte[]]$salt, $iter) {
    $kdf = New-Object Security.Cryptography.Rfc2898DeriveBytes($utf8.GetBytes($pw), $salt, $iter, [Security.Cryptography.HashAlgorithmName]::SHA256)
    return $kdf.GetBytes(64)
}
$script:keyCache = @{}
function CodeKey($code) {
    if (-not $script:keyCache.ContainsKey($code)) { $script:keyCache[$code] = Pbkdf2 $code $utf8.GetBytes('nova-access-v1') 20000 }
    return $script:keyCache[$code]
}
function Seal($k, $text) {
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    $pb = $utf8.GetBytes($text); $iv = New-Object byte[] 16; $rng.GetBytes($iv)
    $aes = [Security.Cryptography.Aes]::Create(); $aes.Mode = 'CBC'; $aes.Padding = 'PKCS7'; $aes.Key = [byte[]]$k[0..31]; $aes.IV = $iv
    $ivct = [byte[]]($iv + $aes.CreateEncryptor().TransformFinalBlock($pb, 0, $pb.Length))
    $tag = (New-Object Security.Cryptography.HMACSHA256(, [byte[]]$k[32..63])).ComputeHash($ivct)
    return [Convert]::ToBase64String([byte[]]($ivct + $tag))
}
function Open-Box($k, $b64) {
    try {
        $all = [Convert]::FromBase64String(($b64 -replace '\s', ''))
        $body = [byte[]]$all[0..($all.Length - 33)]; $tag = [byte[]]$all[($all.Length - 32)..($all.Length - 1)]
        $mine = (New-Object Security.Cryptography.HMACSHA256(, [byte[]]$k[32..63])).ComputeHash($body)
        if ([Convert]::ToBase64String($mine) -ne [Convert]::ToBase64String($tag)) { return $null }
        $aes = [Security.Cryptography.Aes]::Create(); $aes.Mode = 'CBC'; $aes.Padding = 'PKCS7'; $aes.Key = [byte[]]$k[0..31]; $aes.IV = [byte[]]$body[0..15]
        return $utf8.GetString($aes.CreateDecryptor().TransformFinalBlock($body, 16, $body.Length - 16))
    } catch { return $null }
}
function New-Code($taken) {
    $rng = New-Object Random
    for ($i = 0; $i -lt 200; $i++) { $c = [string]($rng.Next(1000, 10000)); if ($taken -notcontains (IdOf $c)) { return $c } }
    throw 'אין קוד פנוי. נסה שוב.'
}
function Pretty($code) { return (($code -split '(.{4})' | Where-Object { $_ }) -join '-') }
# S-057: 6-digit "show details" code (HMAC of the 10-minute window), like NovaCrypto.revealCode
function Reveal-Code($pretty) {
    $win = [int64][Math]::Floor((Now-S) / 600)
    $h = (New-Object Security.Cryptography.HMACSHA256(, $utf8.GetBytes('nova-reveal-v1:' + (Normalize $pretty)))).ComputeHash($utf8.GetBytes([string]$win))
    $o = $h[$h.Length - 1] -band 0x0f
    $bin = (([int64]($h[$o] -band 0x7f)) -shl 24) -bor (([int64]$h[$o + 1]) -shl 16) -bor (([int64]$h[$o + 2]) -shl 8) -bor ([int64]$h[$o + 3])
    return ($bin % 1000000).ToString('000000')
}
function Open-Entry($u) {
    $t = Open-Box (CodeKey (Normalize $u.pretty)) $u.d
    if (-not $t) { return $null }
    return ($t | ConvertFrom-Json)
}
# S-106: change fields of the newest sealed entry and seal it again under the same code (other fields stay)
function Reseal($u, $set) {
    $o = Open-Entry $u
    if (-not $o) { throw "לא הצלחתי לפתוח את הפרטים של $($u.name)." }
    foreach ($k in $set.Keys) { Set-P $o $k ([string]$set[$k]) }
    return Seal (CodeKey (Normalize $u.pretty)) ($o | ConvertTo-Json -Compress)
}

# ── ntfy.sh (NovaRemote.kt) ──────────────────────────────────────────────────
function H24($s) { return (Sha $s).Substring(0, 24) }
function Cmd-Topic($code) { return 'nova-c' + (H24 "cmd|$NovaSalt|$code") }
function Code-Tag($code) { return (H24 "tag|$NovaSalt|$code").Substring(0, 12) }
$PresenceTopic = 'nova-p' + (H24 "presence|$NovaSalt")
$PresenceWindow = 480   # S-269: NOVA reports on a change + every 5 minutes (was 20 min / 1500 s); "x" = closed
$CrashTopic    = 'nova-x' + (H24 "crash|$NovaSalt")
$ReceiptTopic  = 'nova-r' + (H24 "receipt|$NovaSalt")   # S-158: r1|<code tag>|<message id>|<s / c>|<device>|<model>
# S-160 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): Roni's own relay on Cloudflare (tools/nova-relay/worker.js), same API as ntfy.sh.
$RelayHost = 'https://nova-relay.mail-roni.workers.dev/'
function Post-One($url, $body) {
    try { Invoke-WebRequest -UseBasicParsing -Method Post -Uri $url -Body $utf8.GetBytes($body) -TimeoutSec 15 | Out-Null; return $true } catch { return $false }
}
# S-160: to the relay AND ntfy.sh, so NOVA versions from before 240 (they read ntfy.sh only) still get a restart
function Ntfy-Post($topic, $body) {
    $a = Post-One ($RelayHost + $topic) $body
    $b = Post-One ('https://ntfy.sh/' + $topic) $body
    return ($a -or $b)
}
function Ntfy-Parse($text) {
    $out = @()
    foreach ($line in ($text -split "`n")) {
        if (-not $line.Trim()) { continue }
        try { $o = $line | ConvertFrom-Json } catch { continue }
        if ($o.event -eq 'message') { $out += [pscustomobject]@{ at = [int64]$o.time; body = [string]$o.message } }
    }
    return $out
}

# ── GitHub (nova-access) ─────────────────────────────────────────────────────
function Gh-Headers { return @{ Authorization = "Bearer $(Get-Key)"; 'User-Agent' = 'NOVA-Admin-PC'; Accept = 'application/vnd.github+json' } }
function Gh-Get($path) {
    try {
        $r = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/contents/$path" -Headers (Gh-Headers)
        return [pscustomobject]@{ text = $utf8.GetString([Convert]::FromBase64String(($r.content -replace '\s', ''))); sha = $r.sha }
    } catch {
        if ($_.Exception.Response -and [int]$_.Exception.Response.StatusCode -eq 404) { return $null }
        throw
    }
}
# false = someone else changed the file in between (409/422): read again and retry
function Gh-Put($path, $text, $sha, $msg) {
    $body = @{ message = $msg; content = [Convert]::ToBase64String($utf8.GetBytes($text)) }
    if ($sha) { $body.sha = $sha }
    try {
        Invoke-RestMethod -Method Put -Uri "https://api.github.com/repos/$Repo/contents/$path" -Headers (Gh-Headers) -Body $utf8.GetBytes(($body | ConvertTo-Json)) -ContentType 'application/json; charset=utf-8' | Out-Null
        return $true
    } catch {
        $c = 0; if ($_.Exception.Response) { $c = [int]$_.Exception.Response.StatusCode }
        if ($c -eq 409 -or $c -eq 422) { return $false }
        if ($c -eq 401 -or $c -eq 403) { throw 'מפתח GitHub לא תקין או בלי הרשאה' }
        throw
    }
}

# ── the shared list (admin.enc) ──────────────────────────────────────────────
function New-U($s) {
    return [pscustomobject]@{
        id = [string]$s.id; name = [string]$s.name; pretty = [string]$s.pretty; d = [string]$s.d; date = [string](Prop $s 'date' '')
        active = [bool](Prop $s 'active' $true); phone = [string](Prop $s 'phone' ''); mail = [string](Prop $s 'mail' '')
        mod = [int64](Prop $s 'mod' 0); del = [bool](Prop $s 'del' $false); x = [int64](Prop $s 'x' 0); adm = [bool](Prop $s 'adm' $false); k = [int](Prop $s 'k' 0)   # S-385
        fv = [int](Prop $s 'fv' 0); fd = [int64](Prop $s 'fd' 0)   # S-607: required update
        inv = [int64](Prop $s 'inv' 0); invVia = [string](Prop $s 'invVia' ''); inst = [int64](Prop $s 'inst' 0)   # S-155
    }
}
# S-158 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): one message in the shared log (SentMsg in AdminData.kt).
function New-Map($o) { $m = [ordered]@{}; if ($o) { foreach ($p in $o.PSObject.Properties) { $m[$p.Name] = [int64]$p.Value } }; return $m }
function New-M($s) {
    return [pscustomobject]@{ id = [string](Prop $s 'id' ''); at = [int64](Prop $s 'at' 0); text = [string](Prop $s 'text' ''); to = @(@(Prop $s 'to' @()) | Where-Object { $_ } | ForEach-Object { [string]$_ })
        all = [bool](Prop $s 'all' $false); via = [string](Prop $s 'via' ''); seen = (New-Map (Prop $s 'seen' $null)); ok = (New-Map (Prop $s 'ok' $null)) }
}
function M-Json($m) { return [ordered]@{ id = $m.id; at = [int64]$m.at; text = $m.text; to = [object[]]@($m.to); all = [bool]$m.all; via = $m.via; seen = $m.seen; ok = $m.ok } }
function New-Cfg($s) { return [pscustomobject]@{ server = [string](Prop $s 'server' ''); link = [string](Prop $s 'link' $DefaultLink); dlcode = [string](Prop $s 'dlcode' '') } }
$script:users = @(); $script:msgs = @(); $script:cfg = New-Cfg $null; $script:salt = $null; $script:akey = $null; $script:akeyFor = $null
function Admin-Key([byte[]]$salt) {
    $pw = Get-Sync
    $tag = $pw + '|' + [Convert]::ToBase64String($salt)
    if ($script:akeyFor -ne $tag) { $script:akey = Pbkdf2 $pw $salt 100000; $script:akeyFor = $tag }
    return $script:akey
}
function Load-Remote {
    $f = Gh-Get 'admin.enc'
    if (-not $f) { return [pscustomobject]@{ users = @(); cfg = (New-Cfg $null); msgs = @(); sha = $null } }
    $s = $f.text | ConvertFrom-Json
    $plain = Open-Box (Admin-Key ([Convert]::FromBase64String($s.salt))) $s.d
    if (-not $plain) { throw 'SYNC_PASSWORD' }
    $l = $plain | ConvertFrom-Json
    return [pscustomobject]@{ users = @(@($l.users) | Where-Object { $_ } | ForEach-Object { New-U $_ }); cfg = (New-Cfg $l.cfg); msgs = @(@(Prop $l 'msgs' @()) | Where-Object { $_ } | ForEach-Object { New-M $_ }); sha = $f.sha }
}
function List-Json($users, $cfg, $msgs) {
    $u = @($users | ForEach-Object { [ordered]@{ id = $_.id; name = $_.name; pretty = $_.pretty; d = $_.d; date = $_.date; active = [bool]$_.active
        phone = $_.phone; mail = $_.mail; mod = [int64]$_.mod; del = [bool]$_.del; x = [int64]$_.x; k = [int]$_.k; adm = [bool]$_.adm; fv = [int]$_.fv; fd = [int64]$_.fd; inv = [int64]$_.inv; invVia = $_.invVia; inst = [int64]$_.inst } })
    $m = [object[]]@(@($msgs) | Where-Object { $_ } | ForEach-Object { M-Json $_ })   # S-158: the message log rides along
    return (ConvertTo-Json -InputObject ([ordered]@{ users = $u; cfg = [ordered]@{ server = $cfg.server; link = $cfg.link; dlcode = $cfg.dlcode }; msgs = $m }) -Depth 8 -Compress)
}
function Save-Remote($users, $cfg, $msgs, $sha) {
    if (-not $script:salt) { $b = New-Object byte[] 16; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); $script:salt = $b }
    $box = Seal (Admin-Key $script:salt) (List-Json $users $cfg $msgs)
    $file = ConvertTo-Json -InputObject ([ordered]@{ v = 1; salt = [Convert]::ToBase64String([byte[]]$script:salt); d = $box }) -Compress
    return (Gh-Put 'admin.enc' $file $sha 'NOVA admin (PC): update list')
}
# newest change of each user wins (the remote copy on a tie); deleted users stay as a mark
function Merge-Users($remote, $local) {
    $by = [ordered]@{}
    foreach ($u in @($remote) + @($local)) { if (-not $u) { continue }; if (-not $by.Contains($u.id) -or [int64]$u.mod -gt [int64]$by[$u.id].mod) { $by[$u.id] = $u } }
    return @($by.Values | Sort-Object -Property date -Descending | ForEach-Object { New-U $_ })
}
function Save-Cache { try { Write-Text $cacheFile (Protect (List-Json $script:users $script:cfg $script:msgs)) } catch { } }
function Load-Cache {
    try { $l = (Unprotect (Read-Text $cacheFile)) | ConvertFrom-Json; $script:users = @(@($l.users) | Where-Object { $_ } | ForEach-Object { New-U $_ }); $script:cfg = New-Cfg $l.cfg; $script:msgs = @(@(Prop $l 'msgs' @()) | Where-Object { $_ } | ForEach-Object { New-M $_ }) } catch { }
}
function Find($users, $id) { return ($users | Where-Object { $_.id -eq $id } | Select-Object -First 1) }
# read the newest admin.enc, apply $edit on top (it gets $L with .users / .cfg), write it back (retry if the phone wrote in between), then codes.json
function Change([scriptblock]$edit) {
    for ($i = 0; $i -lt 3; $i++) {
        $now = Load-Remote
        $L = [pscustomobject]@{ users = (Merge-Users $now.users $script:users); cfg = $now.cfg; msgs = @($now.msgs) }
        & $edit $L
        if (Save-Remote $L.users $L.cfg $L.msgs $now.sha) {
            $script:users = @($L.users); $script:cfg = $L.cfg; $script:msgs = @($L.msgs); Save-Cache
            Publish-Codes $L.users
            return
        }
    }
    throw 'הרשימה השתנתה בזמן השמירה. נסה שוב.'
}
function Publish-Codes($users) {
    for ($i = 0; $i -lt 3; $i++) {
        $f = Gh-Get 'codes.json'
        $codes = @(); if ($f) { try { $codes = @(($f.text | ConvertFrom-Json).codes | Where-Object { $_ }) } catch { } }
        $off = @($users | Where-Object { -not $_.active -or $_.del } | ForEach-Object { $_.id })
        $on = @{}; $users | Where-Object { $_.active -and -not $_.del } | ForEach-Object { $on[$_.id] = $_ }
        $kept = New-Object System.Collections.ArrayList
        foreach ($c in $codes) {
            if ($off -contains $c.id) { continue }
            $u = $on[[string]$c.id]
            if ($u) {
                Set-P $c 'd' $u.d
                if ($u.x -gt 0) { Set-P $c 'x' ([int64]$u.x) } elseif (Has $c 'x') { $c.PSObject.Properties.Remove('x') }
                if ($u.k -gt 1) { Set-P $c 'k' ([int]$u.k) } elseif (Has $c 'k') { $c.PSObject.Properties.Remove('k') }   # S-385: screens at once
            }
            [void]$kept.Add($c)
        }
        $have = @($kept | ForEach-Object { $_.id })
        foreach ($u in $on.Values) {
            if ($have -contains $u.id) { continue }
            $e = [ordered]@{ id = $u.id; d = $u.d }; if ($u.x -gt 0) { $e.x = [int64]$u.x }; if ($u.k -gt 1) { $e.k = [int]$u.k }
            [void]$kept.Add([pscustomobject]$e)
        }
        $text = '{"v":1,"codes":' + (ConvertTo-Json -InputObject @($kept) -Compress -Depth 4) + '}'
        if ($f -and $f.text.Trim() -eq $text) { return }
        $sha = $null; if ($f) { $sha = $f.sha }
        if (Gh-Put 'codes.json' $text $sha 'NOVA admin (PC): update codes') { return }
    }
    throw 'לא הצלחתי לעדכן את רשימת הקודים. נסה שוב.'
}

# ── install journey (InstallLog.kt), kept on this PC ─────────────────────────
$script:inst = @{}
try { $j = Read-Text $instFile; if ($j) { ($j | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $script:inst[$_.Name] = $_.Value } } } catch { }
function Inst($id) {
    if (-not $script:inst.ContainsKey($id)) { $script:inst[$id] = [pscustomobject]@{ i = 0; v = ''; f = 0; l = 0; d = [pscustomobject]@{} } }
    return $script:inst[$id]
}
function Save-Inst { try { Write-Text $instFile (ConvertTo-Json -InputObject $script:inst -Depth 6 -Compress) } catch { } }
# S-155: the invitation goes into the shared list too, so the phone sees it
function Invited($u, $via) {
    $i = Inst $u.id; $i.i = Now-S; $i.v = $via; Save-Inst
    $id = $u.id; $at = [int64]$i.i
    try { Change { param($L) $x = Find $L.users $id; if ($x) { $x.inv = $at; $x.invVia = $via; $x.mod = Now-Ms } } } catch { }
}
# S-155: one journey for the phone and the PC: local devices + the shared invitation / first activation
function Journey($u) {
    $l = Inst $u.id
    $j = [pscustomobject]@{ i = [int64]$l.i; v = [string]$l.v; f = [int64]$l.f; l = [int64]$l.l; d = $l.d }
    if ([int64]$u.inv -gt $j.i) { $j.i = [int64]$u.inv; $j.v = $u.invVia }
    if ([int64]$u.inst -gt 0 -and ($j.f -eq 0 -or [int64]$u.inst -lt $j.f)) { $j.f = [int64]$u.inst }
    if ($j.f -gt $j.l) { $j.l = $j.f }
    return $j
}
# S-155: first activations seen here go into the shared list once (the earliest one wins)
function Share-FirstSeen {
    $due = @{}
    foreach ($u in $script:users) { $f = [int64](Inst $u.id).f; if ($f -gt 0 -and ($u.inst -eq 0 -or $f -lt $u.inst)) { $due[$u.id] = $f } }
    if ($due.Count -eq 0 -or $script:busy) { return }
    try { Change { param($L) foreach ($x in $L.users) { $f = $due[$x.id]; if ($f -and ($x.inst -eq 0 -or $f -lt $x.inst)) { $x.inst = $f; $x.mod = Now-Ms } } } } catch { }
}
function Inst-Seen($id, $reports) {
    if (-not $reports -or $reports.Count -eq 0) { return }
    $i = Inst $id
    foreach ($s in $reports) {
        $p = $null; if (Has $i.d $s.dev) { $p = $i.d.($s.dev) }
        $ip = ''; $li = ''; if ($s.info) { $ip = [string]$s.info['ip']; $li = [string]$s.info['li'] }   # S-605
        $pip = [string](Prop $p 'ip' ''); $pli = [string](Prop $p 'li' '')
        if (-not $p -or [int64]$p.at -lt $s.at -or ([int64]$p.at -eq $s.at -and -not $pip -and $ip)) {
            if (-not $ip) { $ip = $pip }; if (-not $li) { $li = $pli }
            $m = $s.model; if (-not $m -and $p) { $m = $p.m }
            $v = $s.ver; if ($v -le 0 -and $p) { $v = [int]$p.ver }
            Set-P $i.d $s.dev ([pscustomobject]@{ tv = $s.tv; m = $m; ver = $v; at = $s.at; ip = $ip; li = $li })
        }
        if ([int64]$i.f -eq 0 -or $s.at -lt [int64]$i.f) { $i.f = $s.at }
        if ($s.at -gt [int64]$i.l) { $i.l = $s.at }
    }
}

# ── live state: server status, devices (presence), crash logs ────────────────
$script:live = @{}; $script:devices = @{}; $script:idleDevs = @{}; $script:allRelay = @(); $script:orphans = @(); $script:admins = @{}; $script:grants = @{}
$script:novaLatest = 0; $script:historyRead = $false
$script:crash = [pscustomobject]@{ since = ((Now-S) - 12 * 3600); read = 0; logs = @() }
try { $c = (Read-Text $crashFile) | ConvertFrom-Json; if ($c) { $script:crash = $c; $script:crash.logs = @($c.logs | Where-Object { $_ }) } } catch { }
function Save-Crash { try { Write-Text $crashFile (ConvertTo-Json -InputObject $script:crash -Depth 4 -Compress) } catch { } try { Write-Text (Join-Path $root 'crash_report.txt') ((@($script:crash.logs) | ForEach-Object { (When $_.t) + "`r`n" + $_.x }) -join "`r`n`r`n----------`r`n`r`n") } catch { } } # S-474: full readable crash log for Claude
if (-not ($script:crash.PSObject.Properties.Name -contains 'handled')) { $script:crash | Add-Member -NotePropertyName handled -NotePropertyValue @() -Force } # S-156
$script:crash.handled = @($script:crash.handled | Where-Object { $_ })
Save-Crash   # S-480: crash_report.txt (readable full log) is written at every start, not only after a NEW log arrives
function Crash-Unread { return @($script:crash.logs | Where-Object { [int64]$_.t -gt [int64]$script:crash.read }).Count }
# S-543: a real crash or freeze; sync, hitch, BACK timing, player drop etc. are plain logs.
function Is-Crash($x) { return ($x -match '(?m)^(SUPER NOVA |freeze \(ANR\)|native crash )') -or (($x -match '(?m)^killed') -and ($x -match 'wasForeground=true')) }
function Log-Head($l) { return (When $l.t) + $(if (Is-Crash $l.x) { ' · ⚠ יומן קריסה' } else { ' · יומן' }) }
function Is-Admin($u) { return ($u.adm -or $script:admins[$u.id] -eq $true) }
# S-510 (Roni 2026-11-29): whoever is watching right now is ALWAYS at the top of the list (then admins, then the newest); the list is redrawn after every presence update.
function Is-Watching($u) { if (-not $script:devices) { return $false }; return [bool](@($script:devices[$u.id]) | Where-Object { $_ -and $_.playing -and -not $_.closed }) }
function Shown-Users { return @(@($script:users | Where-Object { -not $_.del }) | Sort-Object -Property @{ Expression = { Is-Watching $_ }; Descending = $true }, @{ Expression = { Is-Admin $_ }; Descending = $true }, @{ Expression = { $_.date }; Descending = $true }) }
function Expired($u) { return ($u.x -gt 0 -and (Now-S) -ge $u.x) }

$script:http = New-Object System.Net.Http.HttpClient
$script:http.Timeout = [TimeSpan]::FromSeconds(15)
$script:http.DefaultRequestHeaders.Add('User-Agent', 'NOVA-Admin-PC')
$script:jobs = New-Object System.Collections.ArrayList
function Fetch($url, [scriptblock]$done, $state) {
    try { [void]$script:jobs.Add(@{ t = $script:http.GetStringAsync($url); done = $done; state = $state }) } catch { }
}
# S-160: one topic from the relay and from ntfy.sh (old NOVA versions write there); $done gets both texts together, or $null if both failed
function Fetch-Topic($path, [scriptblock]$done) {
    $st = @{ n = 0; parts = (New-Object System.Collections.ArrayList); done = $done; ok = $false }
    foreach ($h in @($RelayHost, 'https://ntfy.sh/')) {
        Fetch ($h + $path) { param($text, $s) $s.n++; if ($null -ne $text) { [void]$s.parts.Add($text); $s.ok = $true }; if ($s.n -eq 2) { & $s.done $(if ($s.ok) { $s.parts -join "`n" } else { $null }) } } $st
    }
}
# S-289 (Roni 2026-11-05: "why does it say the server is not connected"): the exact reason of a failed request, in Hebrew, instead of one general message
function Fail-Reason($t) {
    try {
        if ($t.Status -eq 'Canceled') { return 'השרת לא ענה בזמן' }
        $m = ''; $e = $t.Exception; while ($e) { $m += ' ' + $e.Message; $e = $e.InnerException }
        if ($m -match '(\b[1-5]\d\d\b)\s*\(') { return 'השרת החזיר שגיאה ' + $Matches[1] }
        if ($m -match '(?i)No such host|could not be resolved|name or service|nodename') { return 'כתובת השרת לא נמצאה' }
        if ($m -match '(?i)refused|actively') { return 'השרת סירב לחיבור' }
        if ($m -match '(?i)SSL|certificate|TLS|secure channel') { return 'שגיאת אבטחה (SSL) מול השרת' }
        if ($m -match '(?i)timed out|timeout|canceled') { return 'השרת לא ענה בזמן' }
    } catch { }
    return 'אין חיבור לשרת'
}
# S-554: why the provider refused, from its own error page or status word; $null = not recognised
function Page-Reason($text) {
    $plain = [string]$text -replace '(?is)<(script|style).*?</\1>', ' ' -replace '<[^>]+>', ' '
    if ($plain -match '(?i)\bEXPIRED\b|has expired') { return 'המנוי פג אצל הספק' }
    if ($plain -match '(?i)INVALID_CREDENTIALS|password is invalid') { return 'משתמש או סיסמה שגויים' }
    if ($plain -match '(?i)\bBANNED\b') { return 'המנוי נחסם אצל הספק' }
    if ($plain -match '(?i)^\s*DISABLED\s*$|\b(account|user|subscription|line)\s+(is\s+|has been\s+)?disabled\b') { return 'המנוי כבוי אצל הספק' }
    return $null
}
# S-554: one answer of player_api -> what the list shows. noAnswer = we could not find out (try again), not a verdict about the subscription.
function Read-Answer($text, $netError) {
    if ($null -eq $text) { return @{ ok = $false; noAnswer = $true; error = $(if ($netError) { $netError } else { 'אין חיבור לשרת' }) } }
    try { $info = ($text | ConvertFrom-Json).user_info } catch { $info = $null }
    if (-not $info) {
        $why = Page-Reason $text
        if ($why) { return @{ ok = $false; noAnswer = $false; error = $why } }
        return @{ ok = $false; noAnswer = $true; error = 'השרת לא החזיר פרטים' }
    }
    if ([string]$info.auth -eq '0') { return @{ ok = $false; noAnswer = $false; error = 'משתמש או סיסמה שגויים' } }
    $exp = $null; $n = 0L; if ([int64]::TryParse([string]$info.exp_date, [ref]$n)) { $exp = $n }
    $a = 0; [void][int]::TryParse([string]$info.active_cons, [ref]$a); $m = 0; [void][int]::TryParse([string]$info.max_connections, [ref]$m)
    return @{ ok = $true; noAnswer = $false; status = [string]$info.status; active = $a; max = $m; exp = $exp }
}
# S-554: at most 4 checks in flight, so a check's 15 seconds are not spent waiting in line; one retry when there was no answer
$script:chkQ = New-Object System.Collections.Queue; $script:chkRun = 0
function Live-Next {
    while ($script:chkRun -lt 4 -and $script:chkQ.Count) {
        $c = $script:chkQ.Dequeue(); $before = $script:jobs.Count
        Fetch $c.url { param($text, $c) Live-Done $text $c } $c
        if ($script:jobs.Count -gt $before) { $script:chkRun++ }
        else { $script:live[$c.id] = @{ ok = $false; noAnswer = $false; error = 'כתובת השרת לא תקינה'; at = (Now-S) } }
    }
}
function Live-Done($text, $c) {
    $script:chkRun--
    try {
        $r = Read-Answer $text $script:fetchErr
        if ($r.noAnswer -and $c.tries -lt 1) { $c.tries++; $script:chkQ.Enqueue($c) }
        else { $r.at = Now-S; $script:live[$c.id] = $r }
    } finally { Live-Next }
}
function Check-Live {
    $script:chkQ.Clear()
    foreach ($u in @($script:users | Where-Object { $_.active -and -not $_.del })) {
        $g = $script:grants[$u.id + $u.d]
        if (-not $g) {
            $o = Open-Entry $u
            if (-not $o) { $script:live[$u.id] = @{ ok = $false; noAnswer = $false; error = 'הקוד לא נפתח'; at = (Now-S) }; continue }
            $g = @{ s = ([string]$o.s).TrimEnd('/'); u = [string]$o.u; p = [string]$o.p; a = ([string](Prop $o 'a' '') -eq '1') }
            $script:grants[$u.id + $u.d] = $g
        }
        $script:admins[$u.id] = $g.a
        $url = $g.s + '/player_api.php?username=' + [Uri]::EscapeDataString($g.u) + '&password=' + [Uri]::EscapeDataString($g.p)
        $script:chkQ.Enqueue(@{ id = $u.id; url = $url; tries = 0 })
    }
    Live-Next
}
# S-269: the live connection bar (SyncState): relay answer + shared list, with the time of the last good read
$script:relayAt = 0; $script:relayOk = $null; $script:syncAt = 0; $script:syncOk = $null
function Show-Conn {
    try {
        $t = { param($x) if ($x -gt 0) { [DateTimeOffset]::FromUnixTimeSeconds($x).LocalDateTime.ToString('dd/MM HH:mm') } else { '-' } }
        $bad = ($script:relayOk -eq $false) -or ($script:syncOk -eq $false)
        $unk = ($null -eq $script:relayOk) -or ($null -eq $script:syncOk)
        $col = if ($bad) { '#E5675F' } elseif ($unk) { '#FF9F43' } else { '#4CD08A' }
        $a = if ($script:relayOk -eq $false) { 'אין חיבור לשרת הנוכחות, מוצג המצב האחרון (' + (& $t $script:relayAt) + ')' } else { 'נוכחות ' + (& $t $script:relayAt) }
        $b = if ($script:syncOk -eq $false) { 'קובץ משותף לא נקרא (' + (& $t $script:syncAt) + ')' } else { 'רשימה משותפת ' + (& $t $script:syncAt) }
        $oph = $(if (@($script:orphans).Count) { ' · ⚠ פתוח בקוד שלא ברשימה: ' + ((@($script:orphans) | Select-Object -First 3) -join ', ') } else { '' })
        $onn = ''
        try {
            $nm = @{}; foreach ($u in @($script:users | Where-Object { -not $_.del })) { $nm[(Code-Tag (Normalize $u.pretty))] = $u.name }   # S-401: which code each open device is on
            foreach ($x in @($script:allRelay | Where-Object { $_.online } | Select-Object -First 4)) {
                $wn = $(if ($nm.ContainsKey($x.tag)) { $nm[$x.tag] } else { 'קוד לא ברשימה' })
                $onn += "`n" + $(if ($x.playing) { '🟢 ' } else { '🟡 ' }) + "$wn ← " + $(if ($x.model) { $x.model } else { 'מכשיר' }) + " (" + $(if ($x.playing) { 'צופה' } else { 'פתוח' }) + ")"
            }
        } catch { }
        $ui.SyncState.Text = "● $a · $b$oph$onn"
        $ui.SyncState.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString($col)
    } catch { }
}
# S-308 (Roni): the lines shown for one TV: IP (external from the relay, internal from the TV), Android, NOVA, memory, storage, network.
function Dev-Detail($d, $named) {
    $o = @(); $i = $d.info; if (-not $i) { return $o }
    if ($named) { $o += "• $(if ($d.model) { $d.model } else { 'מכשיר' })" }
    $x = @(); if ($i['ip']) { $x += "IP חיצוני: $($i['ip'])" }; if ($i['li']) { $x += "פנימי: $($i['li'])" }; if ($x.Count) { $o += ($x -join ' · ') }
    $x = @(); if ($i['an']) { $x += "אנדרואיד $($i['an'])" }; if ($d.ver -gt 0) { $x += "גרסת NOVA $($d.ver - 1)" }; if ($x.Count) { $o += ($x -join ' · ') }
    $x = @(); if ($i['mem']) { $q = $i['mem'] -split '/'; if ($q.Count -eq 2) { $x += "זיכרון פנוי: $($q[0]) מתוך $($q[1]) MB" } }
    if ($i['st']) { $q = $i['st'] -split '/'; if ($q.Count -eq 2) { $x += "אחסון פנוי: $($q[0]) מתוך $($q[1]) GB" } }; if ($x.Count) { $o += ($x -join ' · ') }
    $net = $null; switch ($i['net']) { 'wifi' { $net = 'Wi-Fi' } 'eth' { $net = 'כבל' } 'cell' { $net = 'סלולרי' } }
    if ($i['jk'] -eq '1') { $o += ('⚠ הממשק מקרטע במכשיר הזה (מומלץ מצב מכשיר חלש, ' + $(if ($d.lite) { 'דלוק' } else { 'כבוי' }) + ')') }   # S-336
    if ($net) { if ($i['ss']) { $net += " $($i['ss'])" }; if ($i['rs']) { $net += " (חוזק $($i['rs']) dBm)" }; $o += "חיבור: $net" }
    return $o
}
# S-336 2026-11-08 (Claude Sonnet 5.5, thread "NOVA phone layout"): the relay keeps ONE finished device list (online / closed / age); this window shows exactly
# that list, like the phone Admin. If the relay is old or does not answer, Check-Presence below judges the raw messages as before ($script:stateOk = $false).
$script:stateOk = $false
function Check-State {
    $now = Now-S
    Fetch ($RelayHost + $PresenceTopic + '/state?days=30&t=' + $now) {
        param($text)
        if ($null -eq $text) { $script:stateOk = $false; return }
        try {
            $j = $text | ConvertFrom-Json
            if ($null -eq $j.now) { $script:stateOk = $false; return }
            $byTag = @{}; $idleTag = @{}; $allRel = @(); $lastRep = @{}
            foreach ($r in @($j.devices)) {
                # S-604: the last report of every device (30 days) goes into the install journey; the live lists below stay at 24 h
                if ([int64]$r.seen -gt 0) { $tgL = [string]$r.tag; if (-not $lastRep.ContainsKey($tgL)) { $lastRep[$tgL] = New-Object System.Collections.ArrayList }; [void]$lastRep[$tgL].Add([pscustomobject]@{ dev = [string]$r.dev; tv = [bool]$r.tv; model = [string]$r.model; at = [int64]$r.seen; ver = [int]$r.ver; info = @{ ip = [string]$r.ip; li = $(if ([string]$r.info -match '(?:^|;)li=([^;]*)') { $Matches[1] } else { '' }) } }) }
                if ([int64]$r.age -gt 86400) { continue }
                $allRel += [pscustomobject]@{ tag = [string]$r.tag; dev = [string]$r.dev; tv = [bool]$r.tv; playing = [bool]$r.playing; online = [bool]$r.online; closed = [bool]$r.closed; model = [string]$r.model; at = [int64]$r.seen; ver = [int]$r.ver; info = [string]$r.info; ip = [string]$r.ip }   # S-399
                if (-not $r.online) {   # S-394: not open now, kept for the "devices on this code" note
                    $di0 = @{}; foreach ($kv in ([string]$r.info).Split(';')) { $kk, $vv = $kv.Split('=', 2); if ($kk) { $di0[$kk] = $vv } }
                    $s0 = [pscustomobject]@{ dev = [string]$r.dev; tv = [bool]$r.tv; closed = [bool]$r.closed; model = [string]$r.model; at = [int64]$r.seen; info = $di0; rule = [string]$r.rule }
                    $tg0 = [string]$r.tag; if (-not $idleTag.ContainsKey($tg0)) { $idleTag[$tg0] = New-Object System.Collections.ArrayList }; [void]$idleTag[$tg0].Add($s0)
                    continue
                }
                $di = @{}; foreach ($kv in ([string]$r.info).Split(';')) { $kk, $vv = $kv.Split('=', 2); if ($kk) { $di[$kk] = $vv } }
                if ($r.ip) { $di['ip'] = [string]$r.ip }
                $s = [pscustomobject]@{ dev = [string]$r.dev; tv = [bool]$r.tv; playing = [bool]$r.playing; closed = $false; model = [string]$r.model; at = [int64]$r.seen; ver = [int]$r.ver; lite = [bool]$r.lite; info = $di; rule = [string]$r.rule }
                $tg = [string]$r.tag
                if (-not $byTag.ContainsKey($tg)) { $byTag[$tg] = New-Object System.Collections.ArrayList }
                [void]$byTag[$tg].Add($s)
            }
            $dev = @{}
            foreach ($u in $script:users) {
                $tag = Code-Tag (Normalize $u.pretty)
                if ($byTag.ContainsKey($tag)) { $open = @($byTag[$tag] | Sort-Object -Property at -Descending); if ($open.Count) { $dev[$u.id] = $open } }
            }
            # S-393 (Roni 2026-11-14: Admin said "not watching" while he watched): devices that are open on a code that is NOT in this list are shown in the status line, not dropped.
            $known = @{}; foreach ($u in $script:users) { $known[(Code-Tag (Normalize $u.pretty))] = $true }
            $orph = @(); foreach ($tg in $byTag.Keys) { if (-not $known.ContainsKey($tg)) { foreach ($x in $byTag[$tg]) { $orph += ($x.model + $(if ($x.playing) { ' (צופה)' } else { '' })) } } }
            $script:orphans = $orph
            $idleMap = @{}
            foreach ($u in $script:users) {
                $tg1 = Code-Tag (Normalize $u.pretty)
                if ($idleTag.ContainsKey($tg1)) { $openDevs = @($dev[$u.id] | ForEach-Object { $_.dev }); $iv = @($idleTag[$tg1] | Where-Object { $openDevs -notcontains $_.dev } | Sort-Object -Property at -Descending); if ($iv.Count) { $idleMap[$u.id] = $iv } }
            }
            $script:idleDevs = $idleMap
            $script:allRelay = @($allRel | Sort-Object -Property @{ Expression = { $_.playing -and $_.online }; Descending = $true }, @{ Expression = { $_.online }; Descending = $true }, @{ Expression = { $_.at }; Descending = $true })
            $script:devices = $dev; $script:stateOk = $true
            foreach ($u in $script:users) { $tgU = Code-Tag (Normalize $u.pretty); if ($lastRep.ContainsKey($tgU)) { Inst-Seen $u.id @($lastRep[$tgU]) } }   # S-604
            Save-Inst
        } catch { $script:stateOk = $false }
    } $null
}
function Check-Presence {
    Check-State
    $now = Now-S
    $since = if ($script:historyRead) { $now - $PresenceWindow } else { $now - 12 * 3600 }
    if (-not $script:historyRead) {
        Fetch ("https://raw.githubusercontent.com/$Repo/main/version.json?t=$now") { param($text) if ($text) { try { $script:novaLatest = [int](($text | ConvertFrom-Json).versionCode) } catch { } } } $null
    }
    Fetch-Topic ("$PresenceTopic/json?poll=1&since=$since") {
        param($text)
        if ($null -eq $text) { $script:relayOk = $false; Show-Conn; return }   # S-269: no answer keeps the last state
        $script:relayOk = $true; $script:relayAt = Now-S; Show-Conn
        $now = Now-S; $all = @{}; $fresh = @{}
        foreach ($m in (Ntfy-Parse $text)) {
            $f = $m.body -split '\|'
            if ($f.Count -lt 6 -or $f[0] -ne 'v1') { continue }
            $ver = 0; if ($f.Count -gt 6) { [void][int]::TryParse($f[6], [ref]$ver) }
            $di = @{}; for ($k = 7; $k -lt $f.Count; $k++) { $t = $f[$k]; if ($t.StartsWith('ip=')) { $di['ip'] = $t.Substring(3) } elseif ($t.StartsWith('x:')) { foreach ($kv in $t.Substring(2).Split(';')) { $kk, $vv = $kv.Split('=', 2); if ($kk) { $di[$kk] = $vv } } } }   # S-308: device details
            $s = [pscustomobject]@{ dev = $f[2]; tv = ($f[3] -eq 'tv'); playing = ($f[4] -eq 'p'); closed = ($f[4] -eq 'x'); model = $f[5]; at = $m.at; ver = $ver; lite = ($f.Count -gt 7 -and $f[7] -eq 'L'); info = $di }   # S-179
            if (-not $all.ContainsKey($f[1])) { $all[$f[1]] = New-Object System.Collections.ArrayList }
            [void]$all[$f[1]].Add($s)
            if ($m.at -lt $now - $PresenceWindow) { continue }
            if (-not $fresh.ContainsKey($f[1])) { $fresh[$f[1]] = @{} }
            $p = $fresh[$f[1]][$s.dev]; if (-not $p -or $p.at -le $s.at) { $fresh[$f[1]][$s.dev] = $s }
        }
        if (-not $script:stateOk) { $script:devices = @{}; $script:idleDevs = @{} }   # S-336: with the relay's finished list the devices come from Check-State
        foreach ($u in $script:users) {
            $tag = Code-Tag (Normalize $u.pretty)
            if (-not $script:stateOk -and $fresh.ContainsKey($tag)) { $open = @($fresh[$tag].Values | Where-Object { -not $_.closed } | Sort-Object -Property at -Descending); if ($open.Count) { $script:devices[$u.id] = $open } }   # S-159
            if ($all.ContainsKey($tag)) { Inst-Seen $u.id @($all[$tag]) }
        }
        Save-Inst
        if ($script:users.Count) { $script:historyRead = $true }
        Share-FirstSeen
    } $null
}
function Check-Crashes {
    Fetch-Topic ("$CrashTopic/json?poll=1&since=" + [int64]$script:crash.since) {
        param($text)
        if ($null -eq $text) { return }
        $old = @($script:crash.logs)
        $seen = @{}; foreach ($o in $old) { $seen[[string]$o.t + '|' + $o.x] = 1 }
        $new = @()
        foreach ($h in @($script:crash.handled)) { $seen['h' + [string]$h] = 1 } # S-156
        foreach ($m in (Ntfy-Parse $text)) { if (-not $seen.ContainsKey([string]$m.at + '|' + $m.body) -and -not $seen.ContainsKey('h' + [string]$m.at)) { $new += [pscustomobject]@{ t = $m.at; x = $m.body } } }
        if ($new.Count -eq 0) { return }
        $script:crash.logs = @(($new + $old) | Sort-Object -Property t -Descending | Select-Object -First 200)
        $script:crash.since = ($new | Measure-Object -Property t -Maximum).Maximum
        Save-Crash
        try { $win.Title = "SUPER NOVA · ניהול · גרסה $PcVersion" + $(if (@($new | Where-Object { Is-Crash $_.x }).Count) { ' · ⚠ קריסה חדשה' } else { ' · יומן חדש' }) } catch { }
    } $null
}

# S-158 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): receipts the screens sent (shown / closed) go into the shared
# log once (the earliest time wins); ntfy keeps them about 12 hours, so the phone or the PC that opens later still catches them.
function Apply-Receipts($msgs, $got) {
    $changed = $false
    foreach ($m in @($msgs)) {
        foreach ($r in $got) {
            if ($r.msg -ne $m.id -or -not ($m.to -contains $r.user)) { continue }
            if (-not $m.seen.Contains($r.user) -or [int64]$m.seen[$r.user] -gt $r.at) { $m.seen[$r.user] = $r.at; $changed = $true }
            if ($r.closed -and (-not $m.ok.Contains($r.user) -or [int64]$m.ok[$r.user] -gt $r.at)) { $m.ok[$r.user] = $r.at; $changed = $true }
        }
    }
    return $changed
}
function Check-Receipts {
    if (-not @($script:msgs).Count) { return }
    Fetch-Topic ("$ReceiptTopic/json?poll=1&since=" + ((Now-S) - 12 * 3600)) {
        param($text)
        if (-not $text -or $script:busy) { return }
        $byTag = @{}; foreach ($u in $script:users) { $byTag[(Code-Tag (Normalize $u.pretty))] = $u.id }
        $got = @(foreach ($m in (Ntfy-Parse $text)) {
            $f = $m.body -split '\|'
            if ($f.Count -lt 4 -or $f[0] -ne 'r1' -or -not $byTag.ContainsKey($f[1])) { continue }
            [pscustomobject]@{ user = $byTag[$f[1]]; msg = $f[2]; closed = ($f[3] -eq 'c'); at = $m.at }
        })
        if (-not $got.Count) { return }
        $copy = @($script:msgs | ForEach-Object { New-M (M-Json $_ | ConvertTo-Json -Depth 4 | ConvertFrom-Json) })
        if (-not (Apply-Receipts $copy $got)) { return }
        try { Change { param($L) [void](Apply-Receipts $L.msgs $got) } } catch { }   # quiet, like Share-FirstSeen
    } $null
}
function Msg-State($m, $id) {
    if ($m.ok.Contains($id)) { return @($Green, "✉ אושרה $(When $m.ok[$id])") }
    if ($m.seen.Contains($id)) { return @($Gold, '✉ על המסך · עוד לא נסגרה') }
    return @($Orange, '✉ ממתינה')
}
function Msg-Counts($m) {
    $ok = @($m.to | Where-Object { $m.ok.Contains($_) }).Count
    $seen = @($m.to | Where-Object { -not $m.ok.Contains($_) -and $m.seen.Contains($_) }).Count
    return "אישרו $ok · על המסך $seen · ממתינים $(@($m.to).Count - $ok - $seen) (מתוך $(@($m.to).Count))"
}
function Last-Msg($u) { return (@($script:msgs) | Where-Object { $_.to -contains $u.id } | Select-Object -First 1) }

# ── texts like the phone ─────────────────────────────────────────────────────
# S-162: what to press on each install pop-up, word for word like the phone (AdminModel.kt INSTALL_POPUPS).
$InstallPopups = "⚠️ קפצה הודעה בהתקנה? כך עוברים:`n" +
    "• מבקש הרשאה ← הגדרות ← הפעל `"אפשר`" ← חזור`n" +
    "• אזהרה / `"לא בטוח`" ← עוד פרטים ← התקן בכל זאת`n" +
    "• `"לשלוח לסריקה?`" ← לא לשלוח`n`n"
function Invite-Text($u) {
    $link = if ($script:cfg.link) { $script:cfg.link } else { $DefaultLink }
    $dl = $script:cfg.dlcode; $code = Normalize $u.pretty
    $phoneLink = if ($dl) { "https://aftv.news/$dl" } else { $link }
    $tvTyped = if ($dl) { $dl } else { $link }
    return "SUPER NOVA  🎬`n`n" +
        "📱 בטלפון / טאבלט - לחץ והתקן:`n`n" +
        "$phoneLink`n`n" +
        "📺 בטלוויזיה - התקן את Downloader:`n`n" +
        "https://play.google.com/store/apps/details?id=com.esaba.downloader`n`n" +
        "פתח אותו, הקלד $tvTyped ולחץ Go.`n`n" +
        $InstallPopups +
        "🔑 הקוד שלך (בטלפון: העתק הדבק ): $code"
}
$SharedText = 'שים לב: הקוד שלך פתוח כרגע ביותר ממכשיר אחד. הקוד אישי ומיועד למכשיר אחד בלבד. אם זה לא אתה, פנה אלינו.'
$Green = '#5BD68A'; $Gold = '#F5C76B'; $Red = '#F06B6B'; $Orange = '#F5A35B'; $Muted = '#8A8A98'
# S-554 (Roni 2026-12-14): the subscription and the device are two separate lines; a failed check never hides what the device does.
function Sub-State($u) {
    $st = $script:live[$u.id]
    if (-not $u.active) { return @($Muted, 'כבוי') }
    if (Expired $u) { return @($Red, "פג תוקף ב-$(Day $u.x)") }
    if (-not $st) { return @($Muted, 'מנוי: בודק...') }
    $at = $(if ($st.at) { " · נבדק $(When $st.at)" } else { '' })
    if (-not $st.ok) {
        if (-not $st.noAnswer) { return @($Red, "מנוי: ❌ $($st.error)$at") }
        $watching = [bool](@($script:devices[$u.id]) | Where-Object { $_ -and $_.playing })
        return @($(if ($watching) { $Gold } else { $Red }), "מנוי: ⚠ $($st.error)$at")
    }
    $bad = switch ([string]$st.status) { 'Expired' { 'המנוי פג אצל הספק' } 'Banned' { 'המנוי נחסם אצל הספק' } 'Disabled' { 'המנוי כבוי אצל הספק' } 'Active' { '' } '' { '' } default { "בשרת: $($st.status)" } }
    if (-not $bad -and $st.exp -and $st.exp -lt (Now-S)) { $bad = 'המנוי פג אצל הספק' }
    if ($bad) { return @($Red, "מנוי: ❌ $bad$at") }
    return @($Green, "מנוי: ✅ תקין$at")
}
function Dev-State($u) {
    if (-not $u.active) { return @($Muted, '') }
    $devs = @($script:devices[$u.id] | Where-Object { $_ })
    $stale = ''; if ($devs.Count) { $ag = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds() - [int64](@($devs | ForEach-Object { $_.at }) | Measure-Object -Maximum).Maximum; if ($ag -gt 120) { $stale = " · דיווח אחרון לפני $([int][Math]::Floor($ag / 60)) דק'" } }   # S-397
    if ($devs | Where-Object { $_.playing }) { return @($Green, ('מכשיר: צופה עכשיו' + $stale)) }
    if ($devs.Count) { return @($Gold, ('מכשיר: NOVA פתוחה · לא צופה' + $stale)) }
    $last = [int64](Journey $u).l
    return @($Muted, ('מכשיר: NOVA סגורה' + $(if ($last -gt 0) { " · נראה לאחרונה $(When $last)" } else { ' · עוד לא נראה' })))
}
function Net-Addr($d, $sep) { return (@((Prop $d 'ip' ''), (Prop $d 'li' '')) | Where-Object { $_ }) -join $sep }   # S-605
function Inst-MaxVer($i) { $m = 0; foreach ($p in $i.d.PSObject.Properties) { if ([int]$p.Value.ver -gt $m) { $m = [int]$p.Value.ver } }; return $m }
function Install-Tag($u) {
    $i = Journey $u
    if ([int64]$i.f -gt 0) { $v = Inst-MaxVer $i; $t = '✔ מותקן'; if ($v -gt 0) { $t += " · $($v - 1)" }; return @($Green, $t) }
    if ([int64]$i.i -gt 0) { return @($Orange, '⏳ הוזמן · טרם הותקן') }
    return @($Muted, 'טרם נשלחה הזמנה')
}
function Shared-Note($u) {   # S-390, S-394, S-395: every open device (also approved / blocked) + devices seen in 24 h that are not open now; admin code = info only
    $d = @($script:devices[$u.id] | Where-Object { $_ })
    $idle = @(); if ($script:idleDevs) { $idle = @($script:idleDevs[$u.id] | Where-Object { $_ }) }   # S-398: indexing a null map threw "Cannot index into a null array"
    $all = @($d) + @($idle); if ($all.Count -lt 2) { return $null }
    $keys = @($all | ForEach-Object { if ($_.info -and $_.info['ip']) { $ip = [string]$_.info['ip']; if ($ip.Contains(':')) { ($ip.Split(':') | Select-Object -First 4) -join ':' } else { $ip } } else { '' } })   # IPv6 outside addresses change per connection
    $net = ''; if (-not ($keys -contains '')) { $net = $(if (@($keys | Select-Object -Unique).Count -eq 1) { ' · באותה רשת (אותו בית)' } else { ' · ברשתות שונות (בתים שונים)' }) }
    $nowS = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    $ago = { param($t) $q = [Math]::Max(0, $nowS - $t); if ($q -lt 90) { "$q שנ'" } elseif ($q -lt 3600) { "$([int][Math]::Floor($q / 60)) דק'" } else { "$([int][Math]::Floor($q / 3600)) שע'" } }
    $rl = { param($x) $(if ($x.rule -eq 'ok') { ' · ✅ מאושר' } elseif ($x.rule -eq 'block') { ' · ⛔ חסום' } else { '' }) }
    $line = { param($x, $state) '• ' + $(if ($x.tv) { '📺 ' } else { '📱 ' }) + $(if ($x.model) { $x.model } else { 'מכשיר' }) + $(if ($x.info -and $x.info['li']) { " · פנימי $($x.info['li'])" } else { '' }) + " · מזהה $(([string]$x.dev).Substring(0, [Math]::Min(4, ([string]$x.dev).Length))) · $state" }
    $open = @($d | Where-Object { -not $_.rule }).Count
    $head = $(if (Is-Admin $u) { "👑 קוד מנהל (ללא חסימות): $($all.Count) מכשירים, פעילים עכשיו: $($d.Count)${net}:" } elseif ($open -ge 2) { "⚠ פתוח עכשיו ב-$open מכשירים${net}:" } else { "ℹ בקוד הזה יש $($all.Count) מכשירים (פעילים עכשיו: $($d.Count))${net}:" })
    $lines = @(); foreach ($x in $d) { $lines += (& $line $x ($(if ($x.playing) { '🟢 צופה עכשיו' } else { '🟢 פתוח, לא צופה' }) + (& $rl $x) + " (עודכן לפני $(& $ago $x.at))")) }
    foreach ($x in $idle) { $lines += (& $line $x ($(if ($x.closed) { '⚪ NOVA סגורה' } else { '⚪ לא פעיל' }) + (& $rl $x) + " (נראה לפני $(& $ago $x.at))")) }
    return $head + "`n" + ($lines -join "`n")
}
function Local-Digits($s) { $d = $s -replace '\D', ''; if ($d.StartsWith('972')) { $d = '0' + $d.Substring(3) }; return $d }
function Matches($u, $q) {
    $q = $q.Trim(); if (-not $q) { return $true }
    if ($u.name -like "*$q*") { return $true }
    $qd = Local-Digits $q
    return ($qd.Length -ge 3 -and (Local-Digits $u.phone).Contains($qd))
}
function Wa-Number($p) { $d = $p -replace '\D', ''; if ($d.StartsWith('0')) { $d = '972' + $d.Substring(1) }; return $d }

# ── window ───────────────────────────────────────────────────────────────────
[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="SUPER NOVA · ניהול" Width="1280" Height="820" MinWidth="1060" MinHeight="660" WindowStartupLocation="CenterScreen"
        FlowDirection="RightToLeft" Background="#0B0D12" FontFamily="Segoe UI" Foreground="#EDEDF2">
  <Window.Resources>
    <Style x:Key="Gold" TargetType="Button">
      <Setter Property="Foreground" Value="#111"/><Setter Property="FontSize" Value="14"/><Setter Property="FontWeight" Value="Bold"/>
      <Setter Property="Padding" Value="16,8"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Margin" Value="4"/>
      <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
        <Border x:Name="B" Background="#F5C76B" CornerRadius="10" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
        <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="B" Property="Opacity" Value="0.85"/></Trigger>
          <Trigger Property="IsEnabled" Value="False"><Setter TargetName="B" Property="Opacity" Value="0.35"/></Trigger></ControlTemplate.Triggers>
      </ControlTemplate></Setter.Value></Setter>
    </Style>
    <Style x:Key="Ghost" TargetType="Button">
      <Setter Property="Foreground" Value="#EDEDF2"/><Setter Property="FontSize" Value="14"/>
      <Setter Property="Padding" Value="12,9"/><Setter Property="Cursor" Value="Hand"/><Setter Property="Margin" Value="4"/>
      <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
        <Border x:Name="B" Background="#151923" BorderBrush="#333A48" BorderThickness="1" CornerRadius="10" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
        <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="B" Property="BorderBrush" Value="#F5C76B"/></Trigger>
          <Trigger Property="IsEnabled" Value="False"><Setter TargetName="B" Property="Opacity" Value="0.35"/></Trigger></ControlTemplate.Triggers>
      </ControlTemplate></Setter.Value></Setter>
    </Style>
    <Style x:Key="Stat" TargetType="Border"><Setter Property="Background" Value="#151923"/><Setter Property="CornerRadius" Value="12"/><Setter Property="Padding" Value="8"/><Setter Property="Margin" Value="3"/></Style>
    <Style TargetType="TextBox">
      <Setter Property="Background" Value="#151923"/><Setter Property="Foreground" Value="White"/><Setter Property="BorderBrush" Value="#333A48"/>
      <Setter Property="Padding" Value="10,7"/><Setter Property="FontSize" Value="15"/><Setter Property="CaretBrush" Value="#F5C76B"/>
    </Style>
    <Style TargetType="ListBoxItem">
      <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ListBoxItem">
        <Border x:Name="B" Background="#151923" CornerRadius="12" Padding="14,10" Margin="0,4" BorderThickness="2" BorderBrush="Transparent"><ContentPresenter/></Border>
        <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="B" Property="Background" Value="#1B2030"/></Trigger>
          <Trigger Property="IsSelected" Value="True"><Setter TargetName="B" Property="BorderBrush" Value="#F5C76B"/></Trigger></ControlTemplate.Triggers>
      </ControlTemplate></Setter.Value></Setter>
    </Style>
  </Window.Resources>
  <DockPanel>
    <Border DockPanel.Dock="Top" BorderBrush="#222" BorderThickness="0,0,0,1" Padding="18,10">
      <DockPanel>
        <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
          <TextBlock Text="★ SUPER NOVA · ניהול" FontSize="24" FontWeight="Bold" Foreground="#F5C76B"/>
          <TextBlock x:Name="SyncState" Text="מחשב" Foreground="#8A8A98" FontSize="13" Margin="14,8,0,0"/>
        </StackPanel>
        <StackPanel Orientation="Horizontal" HorizontalAlignment="Right">
          <Button x:Name="BNew" Content="+ משתמש חדש" Style="{StaticResource Gold}"/>
          <Button x:Name="BAll" Content="✉ הודעה לכל המשתמשים" Style="{StaticResource Ghost}"/>
          <Button x:Name="BUpdateAll" Content="⬇ עדכן את NOVA אצל כולם" Style="{StaticResource Ghost}"/>
          <Button x:Name="BLog" Content="📜 יומן הודעות" Style="{StaticResource Ghost}"/>
          <Button x:Name="BCrash" Content="יומנים" Style="{StaticResource Ghost}"/>
          <Button x:Name="BRefresh" Content="⟳ רענן" Style="{StaticResource Ghost}"/>
          <Button x:Name="BAllDev" Content="📡 כל המכשירים" Style="{StaticResource Ghost}"/>
          <Button x:Name="BUpdate" Content="⬆ בדוק עדכון" Style="{StaticResource Ghost}"/>
          <Button x:Name="BSettings" Content="⚙ הגדרות" Style="{StaticResource Ghost}"/>
          <Button x:Name="BDeleted" Content="♻ משתמשים שנמחקו" Style="{StaticResource Ghost}"/>
          <Button x:Name="BServerAll" Content="🌐 החלף שרת לכולם" Style="{StaticResource Ghost}"/>
        </StackPanel>
      </DockPanel>
    </Border>
    <TextBlock x:Name="Status" DockPanel.Dock="Bottom" Foreground="#A8A8B8" FontSize="13" Margin="18,6" TextWrapping="Wrap"/>
    <Grid>
      <Grid.ColumnDefinitions><ColumnDefinition Width="470"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
      <Border BorderBrush="#222" BorderThickness="0,0,1,0" Padding="14">
        <DockPanel>
          <StackPanel DockPanel.Dock="Top">
            <UniformGrid Columns="4">
              <Border Style="{StaticResource Stat}"><StackPanel><TextBlock x:Name="NUsers" FontSize="24" FontWeight="Bold" Foreground="#F5C76B" HorizontalAlignment="Center"/><TextBlock Text="משתמשים" HorizontalAlignment="Center"/></StackPanel></Border>
              <Border Style="{StaticResource Stat}"><StackPanel><TextBlock x:Name="NWatch" FontSize="24" FontWeight="Bold" Foreground="#5BD68A" HorizontalAlignment="Center"/><TextBlock Text="צופים עכשיו" HorizontalAlignment="Center"/></StackPanel></Border>
              <Border Style="{StaticResource Stat}"><StackPanel><TextBlock x:Name="NEnd" FontSize="24" FontWeight="Bold" Foreground="#F06B6B" HorizontalAlignment="Center"/><TextBlock Text="נגמר השבוע" HorizontalAlignment="Center"/></StackPanel></Border>
              <Border Style="{StaticResource Stat}"><StackPanel><TextBlock x:Name="NOff" FontSize="24" FontWeight="Bold" Foreground="#8A8A98" HorizontalAlignment="Center"/><TextBlock Text="כבויים" HorizontalAlignment="Center"/></StackPanel></Border>
            </UniformGrid>
            <TextBlock x:Name="Load" FontWeight="Bold" Margin="4,8,4,0" Visibility="Collapsed"/>
            <TextBlock x:Name="SharedAll" FontWeight="Bold" Foreground="#F5A35B" Margin="4,4,4,0" Visibility="Collapsed"/>
            <TextBlock x:Name="MsgAll" Foreground="#A8A8B8" FontSize="13" Margin="4,4,4,0" TextWrapping="Wrap" Visibility="Collapsed"/>
            <Grid Margin="0,10,0,0">
              <TextBox x:Name="Search"/>
              <TextBlock x:Name="SearchHint" Text="🔍 חיפוש לפי שם או טלפון" Foreground="#8A8A98" Margin="12,8" IsHitTestVisible="False"/>
            </Grid>
            <TextBlock x:Name="Found" Foreground="#8A8A98" FontSize="12" Margin="6,4,0,0" Visibility="Collapsed"/>
          </StackPanel>
          <TextBlock x:Name="Empty" DockPanel.Dock="Top" Text="אין משתמשים עדיין. לחץ &quot;משתמש חדש&quot;." Foreground="#8A8A98" Margin="10,20" Visibility="Collapsed"/>
          <ListBox x:Name="List" Background="Transparent" BorderThickness="0" Margin="0,6,0,0" ScrollViewer.HorizontalScrollBarVisibility="Disabled" HorizontalContentAlignment="Stretch">
            <ListBox.ItemTemplate><DataTemplate>
              <DockPanel>
                <StackPanel DockPanel.Dock="Right" VerticalAlignment="Center" Margin="8,0,0,0">
                  <Border CornerRadius="8" Padding="8,3" Background="{Binding TagBg}"><TextBlock Text="{Binding Tag}" Foreground="{Binding TagFg}" FontSize="12" FontWeight="Bold"/></Border>
                  <TextBlock Text="{Binding Code}" Foreground="#F5C76B" FontFamily="Consolas" FontSize="13" HorizontalAlignment="Center" Margin="0,4,0,0" FlowDirection="LeftToRight"/>
                </StackPanel>
                <StackPanel>
                  <TextBlock Text="{Binding Name}" Foreground="{Binding NameFg}" FontSize="16" FontWeight="SemiBold"/>
                  <TextBlock Text="{Binding Sub}" Foreground="{Binding SubFg}" FontSize="13" TextWrapping="Wrap"/>
                  <TextBlock Text="{Binding Dev}" Foreground="{Binding DevFg}" FontSize="13" Visibility="{Binding DevVis}" TextWrapping="Wrap"/>
                  <TextBlock Text="{Binding Extra}" Foreground="{Binding ExtraFg}" FontSize="12" Visibility="{Binding ExtraVis}" TextWrapping="Wrap"/>
                  <TextBlock Text="{Binding Msg}" Foreground="{Binding MsgFg}" FontSize="12" FontWeight="Bold" Visibility="{Binding MsgVis}"/>
                </StackPanel>
              </DockPanel>
            </DataTemplate></ListBox.ItemTemplate>
          </ListBox>
        </DockPanel>
      </Border>
      <ScrollViewer Grid.Column="1" VerticalScrollBarVisibility="Auto">
        <StackPanel Margin="24,16">
          <TextBlock x:Name="Pick" Text="בחר משתמש מהרשימה" Foreground="#8A8A98" FontSize="16" Margin="0,30"/>
          <StackPanel x:Name="Card" Visibility="Collapsed">
            <DockPanel>
              <TextBlock x:Name="CCode" DockPanel.Dock="Right" FontSize="26" FontWeight="Bold" Foreground="#F5C76B" FontFamily="Consolas" FlowDirection="LeftToRight" VerticalAlignment="Center"/>
              <TextBlock x:Name="CName" FontSize="28" FontWeight="Bold"/>
            </DockPanel>
            <TextBlock x:Name="CStatus" FontSize="15" Margin="0,4,0,0" TextWrapping="Wrap"/>
            <TextBlock x:Name="CDev" FontSize="15" Margin="0,2,0,0" TextWrapping="Wrap"/>
            <TextBlock x:Name="CInfo" Foreground="#A8A8B8" FontSize="14" Margin="0,4,0,0" TextWrapping="Wrap"/>
            <TextBlock x:Name="CShared" Foreground="#F5A35B" FontWeight="Bold" Margin="0,6,0,0" TextWrapping="Wrap" Visibility="Collapsed"/>
            <Button x:Name="BShared" Content="שלח הודעה: הקוד בשימוש ביותר ממכשיר אחד" Style="{StaticResource Gold}" HorizontalAlignment="Left" Visibility="Collapsed"/>
            <Button x:Name="BDevRules" Content="✅ אשר / ⛔ חסום מכשיר" Style="{StaticResource Gold}" HorizontalAlignment="Left" Visibility="Collapsed"/>
            <Button x:Name="BDevCopy" Content="📋 העתק פרטי מכשיר" Style="{StaticResource Gold}" HorizontalAlignment="Left" Visibility="Collapsed"/>
            <Border Background="#121620" CornerRadius="14" Padding="16,12" Margin="0,12,0,0">
              <StackPanel>
                <TextBlock Text="מסע ההתקנה" Foreground="#F5C76B" FontWeight="Bold" Margin="0,0,0,6"/>
                <StackPanel x:Name="CSteps"/>
              </StackPanel>
            </Border>
            <Border x:Name="CMsgBox" Background="#121620" CornerRadius="14" Padding="16,12" Margin="0,12,0,0" Visibility="Collapsed">
              <StackPanel>
                <TextBlock Text="✉ הודעה אחרונה" Foreground="#F5C76B" FontWeight="Bold" Margin="0,0,0,4"/>
                <TextBlock x:Name="CMsgText" Foreground="#A8A8B8" FontSize="13" TextWrapping="Wrap" Margin="0,0,0,6"/>
                <StackPanel x:Name="CMsgSteps"/>
                <Button x:Name="BMsgLog" Content="📜 כל ההודעות שלו" Style="{StaticResource Ghost}" HorizontalAlignment="Left" Margin="0,8,0,0"/>
              </StackPanel>
            </Border>
            <Button x:Name="BRemind" Content="🔔 שלח תזכורת להתקנה" Style="{StaticResource Gold}" HorizontalAlignment="Left" Margin="4,10,4,0" Visibility="Collapsed"/>
            <UniformGrid x:Name="CButtons" Columns="3" Margin="0,12,0,0">
              <Button x:Name="BWhats" Content="שלח בוואטסאפ" Style="{StaticResource Ghost}"/>
              <Button x:Name="BMail" Content="שלח במייל" Style="{StaticResource Ghost}"/>
              <Button x:Name="BCopy" Content="העתק הודעה" Style="{StaticResource Ghost}"/>
              <Button x:Name="BMsg" Content="✉ הודעה למסך" Style="{StaticResource Ghost}"/>
              <Button x:Name="BRestart" Content="🔄 אתחול NOVA מרחוק" Style="{StaticResource Ghost}"/>
              <Button x:Name="BClose" Content="⏹ סגור את NOVA אצלו" Style="{StaticResource Ghost}"/>
              <Button x:Name="BUpdateUser" Content="⬇ עדכן את NOVA אצלו" Style="{StaticResource Ghost}"/>
              <Button x:Name="BRename" Content="שנה שם תצוגה" Style="{StaticResource Ghost}"/>
              <Button x:Name="BLogin" Content="שנה משתמש וסיסמה" Style="{StaticResource Ghost}"/>
              <Button x:Name="BExpiry" Content="📅 תוקף החשבון" Style="{StaticResource Ghost}"/>
              <Button x:Name="BScreens" Content="📺 מסכים בו-זמנית: 1" Style="{StaticResource Ghost}"/>
              <Button x:Name="BReveal" Content="קוד להצגת פרטים בטלוויזיה" Style="{StaticResource Ghost}"/>
              <Button x:Name="BNewCode" Content="קוד חדש" Style="{StaticResource Ghost}"/>
              <Button x:Name="BAdmin" Content="👑 הפוך לקוד מנהל שלי" Style="{StaticResource Ghost}"/>
              <Button x:Name="BOff" Content="כבה משתמש" Style="{StaticResource Ghost}" Foreground="#F06B6B"/>
              <Button x:Name="BOn" Content="הפעל מחדש" Style="{StaticResource Ghost}"/>
              <Button x:Name="BDel" Content="מחק משתמש כבוי" Style="{StaticResource Ghost}" Foreground="#F06B6B"/>
            </UniformGrid>
          </StackPanel>
        </StackPanel>
      </ScrollViewer>
    </Grid>
  </DockPanel>
</Window>
'@
$win = [Windows.Markup.XamlReader]::Load((New-Object System.Xml.XmlNodeReader $xaml))
$win.Title = "SUPER NOVA · ניהול · גרסה $PcVersion"   # S-164
$script:lastInput = Get-Date   # S-164: self-update restarts only after a minute without typing / clicking
$win.Add_PreviewKeyDown({ $script:lastInput = Get-Date }); $win.Add_PreviewMouseDown({ $script:lastInput = Get-Date })
$ui = @{}
$xaml.SelectNodes('//*[@*[local-name()="Name"]]') | ForEach-Object { $n = $_.Attributes | Where-Object { $_.LocalName -eq 'Name' } | Select-Object -First 1; $ui[$n.Value] = $win.FindName($n.Value) }
$bc = New-Object Windows.Media.BrushConverter
function Brush($c) { return $bc.ConvertFromString($c) }
function Say($t) { $ui.Status.Text = $t }
function Pump { $win.Dispatcher.Invoke([Action]{}, 'Background') }

# ── small dialogs (like the phone's AlertDialogs) ───────────────────────────
function New-Dialog($title) {
    $d = New-Object Windows.Window
    $d.Title = $title; $d.Owner = $win; $d.WindowStartupLocation = 'CenterOwner'; $d.SizeToContent = 'WidthAndHeight'; $d.ResizeMode = 'NoResize'
    $d.FlowDirection = 'RightToLeft'; $d.Background = Brush '#121620'; $d.Foreground = Brush '#EDEDF2'; $d.FontFamily = 'Segoe UI'; $d.FontSize = 15
    $p = New-Object Windows.Controls.StackPanel; $p.Margin = (New-Object Windows.Thickness(22,22,22,22)); $p.MinWidth = 440; $p.MaxWidth = 620; $d.Content = $p
    $h = New-Object Windows.Controls.TextBlock; $h.Text = $title; $h.FontSize = 20; $h.FontWeight = [Windows.FontWeights]::Bold; $h.Foreground = Brush $Gold; $h.Margin = (New-Object Windows.Thickness(0,0,0,12)); $h.TextWrapping = 'Wrap'
    [void]$p.Children.Add($h)
    return @{ win = $d; panel = $p; result = $null }
}
function Add-Text($dlg, $t, $color) {
    $b = New-Object Windows.Controls.TextBlock; $b.Text = $t; $b.TextWrapping = 'Wrap'; $b.Margin = (New-Object Windows.Thickness(0,2,0,8))
    if ($color) { $b.Foreground = Brush $color } else { $b.Foreground = Brush '#A8A8B8' }
    [void]$dlg.panel.Children.Add($b); return $b
}
function Add-Box($dlg, $label, $value, $ltr, $multi) {
    if ($label) { [void](Add-Text $dlg $label $null) }
    $t = New-Object Windows.Controls.TextBox; $t.Text = $value; $t.Margin = (New-Object Windows.Thickness(0,0,0,10))
    $t.Style = $win.FindResource([Windows.Controls.TextBox])
    if ($ltr) { $t.FlowDirection = 'LeftToRight' }
    if ($multi) { $t.AcceptsReturn = $true; $t.TextWrapping = 'Wrap'; $t.MinHeight = 110; $t.VerticalScrollBarVisibility = 'Auto' }
    [void]$dlg.panel.Children.Add($t); return $t
}
function Add-Btn($dlg, $text, $gold, [scriptblock]$click, $color) {
    $b = New-Object Windows.Controls.Button; $b.Content = $text; $b.HorizontalAlignment = 'Stretch'
    $b.Style = $win.FindResource($(if ($gold) { 'Gold' } else { 'Ghost' }))
    if ($color) { $b.Foreground = Brush $color }
    $b.Tag = @{ dlg = $dlg; click = $click; v = $null }
    $b.Add_Click({ param($s, $e) $t = $s.Tag; & $t.click $t.dlg $t.v })
    [void]$dlg.panel.Children.Add($b); return $b
}
function Close-Dlg($dlg, $r) { $dlg.result = $r; $dlg.win.Close() }
function Ask($title, $label, $value, $ltr, $multi, $okText) {
    $d = New-Dialog $title
    $box = Add-Box $d $label $value $ltr $multi
    $d.box = $box
    [void](Add-Btn $d $(if ($okText) { $okText } else { 'שמור' }) $true { param($x) Close-Dlg $x $x.box.Text })
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    $d.win.Tag = $box
    $d.win.Add_ContentRendered({ param($s, $e) [void]$s.Tag.Focus() })
    [void]$d.win.ShowDialog(); return $d.result
}
function Confirm($title, $text) { return ([Windows.MessageBox]::Show($text, $title, 'YesNo') -eq 'Yes') }

# ── work: every change goes through admin.enc + codes.json ───────────────────
$script:busy = $false
function Work([scriptblock]$block, $okText) {
    if ($script:busy) { return }
    $script:busy = $true; Say 'מסנכרן...'; Pump
    try { & $block; if ($okText) { Say $okText } }
    catch { if ($_.Exception.Message -eq 'SYNC_PASSWORD') { Say 'סיסמת הסנכרון לא תואמת לזו שבטלפון. בדוק בהגדרות.' } else { Say ('משהו השתבש: ' + $_.Exception.Message) } }
    finally { $script:busy = $false; Refresh-UI }
}
function Ready { return ((Test-Path $keyFile) -and (Test-Path $syncFile)) }
function Load-All {
    if (-not (Ready)) { Say 'צריך מפתח GitHub וסיסמת סנכרון (אותה סיסמה כמו בטלפון). לחץ ⚙ הגדרות.'; return }
    Work {
        $r = Load-Remote
        $script:users = @(Merge-Users $r.users @()); $script:cfg = $r.cfg; $script:msgs = @($r.msgs); Save-Cache
        $script:syncOk = $true; $script:syncAt = Now-S; Show-Conn   # S-269
        Check-Live; Check-Presence; Check-Crashes; Check-Receipts
    } 'הכול מעודכן.'
}

# S-601: the provider line of a code (server + user, no password); codes on the same line are counted once
function Line-Key($u) { $g = $script:grants[$u.id + $u.d]; if ($g) { return ($g.s + '|' + $g.u).ToLower() }; return [string]$u.id }

# ── list + card ──────────────────────────────────────────────────────────────
$script:sel = $null
function Refresh-UI {
    $all = Shown-Users; $now = Now-S
    $ui.NUsers.Text = $all.Count
    $ui.NWatch.Text = @($all | Where-Object { @($script:devices[$_.id] | Where-Object { $_ -and $_.playing }).Count }).Count
    $ui.NEnd.Text = @($all | Where-Object { $l = $script:live[$_.id]; $l -and $l.exp -and $l.exp -ge $now -and $l.exp -le ($now + 7 * 86400) }).Count
    $ui.NOff.Text = @($all | Where-Object { -not $_.active }).Count
    # S-601: the provider's answer, each subscription line once, with a row per line
    $lines = [ordered]@{}; foreach ($au in @($all | Where-Object { $_.active })) { $x = $script:live[$au.id]; if ($x -and $x.ok) { $k = Line-Key $au; if (-not $lines.Contains($k)) { $lines[$k] = @{ st = $x; names = @() } }; if ($x.at -gt $lines[$k].st.at) { $lines[$k].st = $x }; $lines[$k].names += $au.name } }
    if ($lines.Count) {
        $on = 0; $max = 0; foreach ($l in $lines.Values) { $on += $l.st.active; $max += $l.st.max }
        $pct = 0; if ($max -gt 0) { $pct = [int][Math]::Floor($on * 100 / $max) }
        $t = "לפי הספק עכשיו: $on $(if ($on -eq 1) { 'חיבור' } else { 'חיבורים' })"; if ($max -gt 0) { $t += " מתוך $max" }
        $t += " · $(if ($lines.Count -eq 1) { 'מנוי אחד' } else { "$($lines.Count) מנויים" })"
        foreach ($l in $lines.Values) { $t += "`n$($l.names -join ', '): $($l.st.active) מתוך $($l.st.max)" }
        $ui.Load.Text = $t; $ui.Load.Foreground = Brush $(if ($pct -ge 90) { $Red } elseif ($pct -ge 60) { $Orange } else { $Green }); $ui.Load.Visibility = 'Visible'
    } else { $ui.Load.Visibility = 'Collapsed' }
    $sh = @($all | Where-Object { -not (Is-Admin $_) -and @($script:devices[$_.id] | Where-Object { $_ -and -not $_.rule }).Count -gt 1 }).Count
    if ($sh) { $ui.SharedAll.Text = "⚠ $sh $(if ($sh -eq 1) { 'קוד פתוח' } else { 'קודים פתוחים' }) ביותר ממכשיר אחד כרגע"; $ui.SharedAll.Visibility = 'Visible' } else { $ui.SharedAll.Visibility = 'Collapsed' }
    $ga = @($script:msgs) | Where-Object { $_.all } | Select-Object -First 1   # S-158
    if ($ga) { $ui.MsgAll.Text = '✉ הודעה אחרונה לכולם: ' + (Msg-Counts $ga); $ui.MsgAll.Visibility = 'Visible' } else { $ui.MsgAll.Visibility = 'Collapsed' }
    $ui.BLog.Content = "📜 יומן הודעות ($(@($script:msgs).Count))"
    $cu = Crash-Unread
    $cc = @($script:crash.logs | Where-Object { [int64]$_.t -gt [int64]$script:crash.read -and (Is-Crash $_.x) }).Count
    $ui.BCrash.Content = $(if ($cc -gt 0) { "⚠ יומני קריסה: $cc חדשים" } elseif ($cu -gt 0) { "יומנים: $cu חדשים" } else { "יומנים ($(@($script:crash.logs).Count))" })
    $ui.BCrash.Foreground = Brush $(if ($cc -gt 0) { $Orange } else { '#EDEDF2' })
    $q = $ui.Search.Text
    $shown = @($all | Where-Object { Matches $_ $q })
    $ui.Found.Text = "נמצאו $($shown.Count)"; $ui.Found.Visibility = $(if ($q.Trim()) { 'Visible' } else { 'Collapsed' })
    $ui.Empty.Visibility = $(if ($all.Count) { 'Collapsed' } else { 'Visible' })
    $rows = @($shown | ForEach-Object {
        $u = $_; $st = Sub-State $u; $dst = Dev-State $u; $tg = Install-Tag $u; $adm = Is-Admin $u
        $ex = @(); $exc = $Muted
        if ($adm) { $ex += 'קוד מנהל · נספר לבדיקות' }
        $l = $script:live[$u.id]; if ($l -and $l.exp) { $ex += "בתוקף עד $(Day $l.exp)" }
        if ($u.x -gt 0) { $ex += "NOVA עד $(Day $u.x)"; if (Expired $u) { $exc = $Red } }
        $sn = Shared-Note $u; if ($sn) { $ex += $sn; $exc = $Orange }
        if ($u.active -and $script:grants[$u.id + $u.d]) { $k = Line-Key $u; $tw = @($all | Where-Object { $_.id -ne $u.id -and $_.active -and (Line-Key $_) -eq $k } | ForEach-Object { $_.name }); if ($tw.Count) { $ex += '🔗 אותו מנוי גם אצל: ' + ($tw -join ', '); $exc = $Orange } }   # S-601
        # S-348 (Roni 2026-11-08): every open device on the row itself: type, model and IP (external, then internal), no click needed
        foreach ($dv in @($script:devices[$u.id] | Where-Object { $_ })) { $ip = @(); if ($dv.info -and $dv.info['ip']) { $ip += [string]$dv.info['ip'] }; if ($dv.info -and $dv.info['li']) { $ip += [string]$dv.info['li'] }; $ex += (($(if ($dv.tv) { '📺' } else { '📱' })) + ' ' + $(if ($dv.model) { $dv.model } else { 'מכשיר' }) + $(if ($ip.Count) { ' · ' + ($ip -join ' / ') } else { '' })) }
        if (-not @($script:devices[$u.id] | Where-Object { $_ }).Count) {   # S-605: NOVA closed: the last device and the address it connected from
            $ld = @((Journey $u).d.PSObject.Properties | ForEach-Object { $_.Value } | Sort-Object -Property { [int64]$_.at } -Descending)[0]
            $na = Net-Addr $ld ' / '; if ($na) { $ex += $(if ($ld.tv) { '📺' } else { '📱' }) + ' ' + $(if ($ld.m) { $ld.m } else { 'מכשיר' }) + " · כתובת אחרונה $na" }
        }
        $lm = Last-Msg $u; $ms = $(if ($lm) { Msg-State $lm $u.id } else { @($Muted, '') })   # S-158
        $tagBg = $(if ($tg[0] -eq $Green) { '#1F3A2A' } elseif ($tg[0] -eq $Orange) { '#3A321F' } else { '#252830' })
        [pscustomobject]@{ Id = $u.id; Name = $(if ($adm) { "👑 $($u.name)" } else { $u.name }); NameFg = $(if ($adm) { $Gold } else { '#FFFFFF' })
            Sub = $st[1]; SubFg = $st[0]; Dev = $dst[1]; DevFg = $dst[0]; DevVis = $(if ($dst[1]) { 'Visible' } else { 'Collapsed' }); Tag = $tg[1]; TagFg = $tg[0]; TagBg = $tagBg; Code = ($u.pretty -replace '-', '')
            Extra = ($ex -join "`n"); ExtraFg = $exc; ExtraVis = $(if ($ex.Count) { 'Visible' } else { 'Collapsed' })
            Msg = $ms[1]; MsgFg = $ms[0]; MsgVis = $(if ($lm) { 'Visible' } else { 'Collapsed' }) }
    })
    $script:refreshing = $true
    $ui.List.ItemsSource = $rows
    if ($script:sel) { $ui.List.SelectedItem = ($rows | Where-Object { $_.Id -eq $script:sel } | Select-Object -First 1) }
    $script:refreshing = $false
    Show-Card
}
function Cur { if (-not $script:sel) { return $null }; return (Find $script:users $script:sel) }
function Step($done, $text) {
    $t = New-Object Windows.Controls.TextBlock; $t.Text = $(if ($done) { '✔ ' } else { '○ ' }) + $text; $t.FontSize = 14; $t.Margin = (New-Object Windows.Thickness(0,2,0,2))
    $t.Foreground = Brush $(if ($done) { $Green } else { $Muted }); [void]$ui.CSteps.Children.Add($t)
}
function Line($text, $color) { $t = New-Object Windows.Controls.TextBlock; $t.Text = $text; $t.FontSize = 13; $t.Margin = (New-Object Windows.Thickness(0,2,0,2)); $t.Foreground = Brush $color; [void]$ui.CSteps.Children.Add($t) }
function Msg-Line($done, $text, $color) {
    $t = New-Object Windows.Controls.TextBlock; $t.Text = $(if ($done) { '✔ ' } else { '○ ' }) + $text; $t.FontSize = 13; $t.Margin = (New-Object Windows.Thickness(0,2,0,2))
    $t.Foreground = Brush $color; if ($done -and $text.StartsWith('אושרה')) { $t.FontWeight = [Windows.FontWeights]::Bold }; [void]$ui.CMsgSteps.Children.Add($t)
}
function Show-Card {
    $u = Cur
    if (-not $u -or $u.del) { $ui.Card.Visibility = 'Collapsed'; $ui.Pick.Visibility = 'Visible'; return }
    $ui.Card.Visibility = 'Visible'; $ui.Pick.Visibility = 'Collapsed'
    $adm = Is-Admin $u
    $ui.CName.Text = $(if ($adm) { "👑 $($u.name)" } else { $u.name }); $ui.CCode.Text = ($u.pretty -replace '-', '')
    $st = Sub-State $u; $ui.CStatus.Text = $st[1]; $ui.CStatus.Foreground = Brush $st[0]
    $dst = Dev-State $u; $ui.CDev.Text = $dst[1]; $ui.CDev.Foreground = Brush $dst[0]
    $info = @(); if ($u.phone) { $info += "טלפון: $($u.phone)" }; if ($u.mail) { $info += "מייל: $($u.mail)" }
    if (-not $adm) { $info += $(if ($u.x -gt 0) { "תוקף החשבון: עד $(Day $u.x)" } else { 'תוקף החשבון: ללא הגבלה' }) }
    $devs = @($script:devices[$u.id] | Where-Object { $_ })
    if ($devs.Count -eq 1) { $info += "פתוח עכשיו ב: $($devs[0].model)$(if ($devs[0].playing) { ' · צופה' } else { ' · לא צופה' })$(if ($devs[0].lite) { ' · מצב קל' } else { '' })" }   # S-179
    $det = @(); foreach ($dv in $devs) { $det += @(Dev-Detail $dv ($devs.Count -gt 1)) }   # S-308
    $ui.CInfo.Text = ($info -join ' · ') + $(if ($det.Count) { "`n" + ($det -join "`n") } else { '' })
    $sn = Shared-Note $u
    $ui.CShared.Text = $sn; $ui.CShared.Visibility = $(if ($sn) { 'Visible' } else { 'Collapsed' }); $ui.BShared.Visibility = $(if ($sn -and -not (Is-Admin $u) -and @($devs | Where-Object { -not $_.rule }).Count -gt 1) { 'Visible' } else { 'Collapsed' }); $ui.BDevCopy.Visibility = $(if ($devs.Count) { 'Visible' } else { 'Collapsed' }); $ui.BDevRules.Visibility = $(if ($devs.Count -gt 1 -and -not (Is-Admin $u)) { 'Visible' } else { 'Collapsed' })
    $ui.CSteps.Children.Clear()
    $i = Journey $u
    Step $true "הקוד נוצר · $($u.date)"
    if ([int64]$i.i -gt 0) { Step $true ("הזמנה נשלחה" + $(if ($i.v) { " ב$($i.v)" } else { '' }) + " · $(When $i.i)") } else { Step $false 'הזמנה עוד לא נשלחה' }
    if ([int64]$i.f -gt 0) { Step $true "NOVA הותקנה והקוד הופעל · $(When $i.f)" } else { Step $false 'NOVA עוד לא נפתחה עם הקוד' }
    foreach ($p in @($i.d.PSObject.Properties | Sort-Object -Property { [int64]$_.Value.at } -Descending)) {
        $d = $p.Value; $v = [int]$d.ver
        $vt = if ($v -le 0) { 'גרסה ישנה (לפני 223)' } else { "גרסה $($v - 1)" + $(if ($script:novaLatest -gt 0 -and $v -lt $script:novaLatest) { ' (ישנה)' } else { ' (מעודכנת)' }) }
        Line ("    " + $(if ($d.tv) { '📺' } else { '📱' }) + " " + $(if ($d.m) { $d.m } else { 'מכשיר' }) + " · $vt · $(When $d.at)") $Muted
        $na = @(); if (Prop $d 'ip' '') { $na += "כתובת רשת: $($d.ip)" }; if (Prop $d 'li' '') { $na += "פנימית: $($d.li)" }; if ($na.Count) { Line ('        🌐 ' + ($na -join ' · ')) $Muted }   # S-605
    }
    if ([int64]$i.l -gt 0) { Line "🕒 נראה לאחרונה: $(When $i.l)" '#FFFFFF' }
    # S-158: the last screen message to this user: sent, shown on the screen, "סגור" pressed
    $lm = Last-Msg $u; $ui.CMsgSteps.Children.Clear()
    if ($lm) {
        $ui.CMsgBox.Visibility = 'Visible'; $ui.CMsgText.Text = '"' + $(if ($lm.text.Length -gt 120) { $lm.text.Substring(0, 120) } else { $lm.text }) + '"'
        Msg-Line $true ("נשלחה · $(When $lm.at)" + $(if ($lm.via) { " · מה$($lm.via)" } else { '' })) $Green
        if ($lm.seen.Contains($u.id)) { Msg-Line $true "הופיעה על המסך · $(When $lm.seen[$u.id])" $Green } else { Msg-Line $false 'עוד לא הופיעה על המסך' $Orange }
        if ($lm.ok.Contains($u.id)) { Msg-Line $true "אושרה (נלחץ `"סגור`") · $(When $lm.ok[$u.id])" $Green } elseif ($lm.seen.Contains($u.id)) { Msg-Line $false 'עוד לא נלחץ "סגור"' $Gold }
        $ui.BMsgLog.Content = "📜 כל ההודעות שלו ($(@($script:msgs | Where-Object { $_.to -contains $u.id }).Count))"
    } else { $ui.CMsgBox.Visibility = 'Collapsed' }
    $ui.BRemind.Visibility = $(if ([int64]$i.f -eq 0 -and [int64]$i.i -gt 0 -and (Now-S) - [int64]$i.i -gt 2 * 86400) { 'Visible' } else { 'Collapsed' })
    $ui.BAdmin.Content = $(if ($adm) { '👑 קוד מנהל: פעיל (לחץ להחזיר למשתמש רגיל)' } else { '👑 הפוך לקוד מנהל שלי' })
    $ui.BExpiry.Content = $(if ($u.x -gt 0) { "📅 תוקף החשבון: עד $(Day $u.x)" } else { '📅 תוקף החשבון: ללא הגבלה' })
    $ui.BExpiry.Visibility = $(if ($adm) { 'Collapsed' } else { 'Visible' })
    $ui.BScreens.Content = "📺 מסכים בו-זמנית: $([Math]::Max(1, [int]$u.k))"   # S-385
    $ui.BScreens.Visibility = $(if ($adm) { 'Collapsed' } else { 'Visible' })
    $ui.BOff.Visibility = $(if (-not $adm -and $u.active) { 'Visible' } else { 'Collapsed' })
    $ui.BOn.Visibility = $(if (-not $adm -and -not $u.active) { 'Visible' } else { 'Collapsed' })
    $ui.BDel.Visibility = $ui.BOn.Visibility
    foreach ($b in 'BWhats', 'BMail', 'BCopy', 'BMsg', 'BRestart', 'BClose', 'BUpdateUser', 'BRename', 'BLogin', 'BReveal', 'BNewCode', 'BAdmin', 'BOff', 'BOn', 'BDel', 'BShared', 'BDevCopy', 'BDevRules', 'BRemind', 'BExpiry', 'BScreens') { $ui[$b].IsEnabled = -not $script:busy }
}

# ── actions (AdminModel.kt) ──────────────────────────────────────────────────
function Send-Whats($u, $pre) {
    $p = $u.phone
    if (-not $p) { $p = Ask "מספר הטלפון של $($u.name)" 'אפשר להשאיר ריק' '' $true $false 'המשך'; if ($null -eq $p) { return }; $p = $p.Trim(); if ($p) { Set-Contact $u $p $null } }
    if (-not $pre) { Invited $u 'וואטסאפ' }
    Start-Process ('https://wa.me/' + (Wa-Number $p) + '?text=' + [Uri]::EscapeDataString($pre + (Invite-Text $u)))
    Say "וואטסאפ נפתח מול $($u.name). לחץ שלח."; Show-Card
}
function Send-Mail($u, $pre) {
    $m = $u.mail
    if (-not $m) { $m = Ask "המייל של $($u.name)" 'אפשר להשאיר ריק' '' $true $false 'המשך'; if ($null -eq $m) { return }; $m = $m.Trim(); if ($m) { Set-Contact $u $null $m } }
    if (-not $pre) { Invited $u 'מייל' }
    Start-Process ('mailto:' + $m + '?subject=' + [Uri]::EscapeDataString('NOVA - הקוד שלך') + '&body=' + [Uri]::EscapeDataString((($pre + (Invite-Text $u)) -replace "`n", "`r`n")))
    Say "מייל מוכן ל-$($u.name) נפתח. לחץ שלח."; Show-Card
}
function Set-Contact($u, $phone, $mail) {
    $id = $u.id
    Work { Change { param($L) $x = Find $L.users $id; if ($phone) { $x.phone = $phone }; if ($mail) { $x.mail = $mail }; $x.mod = Now-Ms } } $null
    $u2 = Cur; if ($u2) { $u.phone = $u2.phone; $u.mail = $u2.mail }
}
function Send-Message($targets, $text) {
    $t = $text.Trim(); if (-not $t) { Say 'ההודעה ריקה.'; return }
    $ids = @($targets | Where-Object { $_.active -and -not $_.del } | ForEach-Object { $_.id })
    $mi = [string](Now-Ms)
    $ok = $(if ($ids.Count -eq 1) { 'ההודעה נשלחה. היא תופיע על המסך שלו בתוך כ-3 דקות (רק בטלוויזיה שמחוברת בקוד הזה).' } else { "ההודעה נשלחה ל-$($ids.Count) משתמשים. היא תופיע על המסכים בתוך כ-3 דקות." })
    $sent = New-M ([pscustomobject]@{ id = $mi; at = (Now-S); text = $t; to = $ids; all = (@($targets).Count -gt 1); via = 'מחשב' })   # S-158: into the shared log
    Work { Change { param($L) foreach ($x in $L.users) { if ($ids -contains $x.id) { $x.d = Reseal $x @{ m = $t; mi = $mi }; $x.mod = Now-Ms } }
        $L.msgs = @(@($sent) + @($L.msgs | Where-Object { $_.id -ne $mi }) | Select-Object -First 50) } } $ok
}
function New-User {
    $d = New-Dialog 'משתמש חדש'
    $d.n = Add-Box $d 'שם (כפי שיופיע בטלוויזיה)' '' $false $false
    $d.u = Add-Box $d 'שם משתמש (באנגלית)' '' $true $false
    [void](Add-Text $d 'סיסמה' $null)
    $pw = New-Object Windows.Controls.PasswordBox; $pw.FlowDirection = 'LeftToRight'; $pw.Margin = (New-Object Windows.Thickness(0,0,0,10)); $pw.Padding = (New-Object Windows.Thickness(10,7,10,7)); $pw.FontSize = 15
    $pw.Background = Brush '#151923'; $pw.Foreground = Brush '#FFFFFF'; $pw.BorderBrush = Brush '#333A48'; [void]$d.panel.Children.Add($pw); $d.p = $pw
    $d.s = Add-Box $d 'שרת' $script:cfg.server $true $false
    $d.ph = Add-Box $d 'טלפון לוואטסאפ (לא חובה)' '' $true $false
    $d.m = Add-Box $d 'מייל (לא חובה)' '' $true $false
    $d.until = [int64]0   # S-553: the end date of the new account (0 = no limit)
    $d.eb = Add-Btn $d '📅 תוקף החשבון: ללא הגבלה' $false { param($x)
        $t = Choose-Expiry 'תוקף החשבון החדש' 0 $x.win
        if ($null -ne $t) { $x.until = [int64]$t; $x.eb.Content = $(if ($x.until -gt 0) { "📅 תוקף החשבון: עד $(Day $x.until)" } else { '📅 תוקף החשבון: ללא הגבלה' }) } }
    [void](Add-Btn $d 'צור קוד' $true { param($x) Close-Dlg $x 'ok' })
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($d.result -ne 'ok') { return }
    $name = $d.n.Text.Trim(); $user = $d.u.Text.Trim(); $pass = $d.p.Password; $server = $d.s.Text.Trim(); $phone = $d.ph.Text.Trim(); $mail = $d.m.Text.Trim()
    $d.p.Clear()
    $until = [int64]$d.until
    if (-not $name -or -not $user -or -not $pass -or -not $server) { Say 'חסר פרט: שם, משתמש, סיסמה ושרת.'; return }
    if (($user + $pass) -match '[\u0590-\u05FF]') { Say 'משתמש או סיסמה הוקלדו בעברית. עבור לאנגלית (Alt+Shift) והקלד שוב.'; return }
    if ($server -notmatch '^http') { $server = 'http://' + $server }
    $script:newId = $null
    Work {
        Change {
            param($L)
            $code = New-Code @($L.users | ForEach-Object { $_.id })
            $plain = '{"n":' + (Js $name) + ',"s":' + (Js $server) + ',"u":' + (Js $user) + ',"p":' + (Js $pass) + '}'
            $nu = New-U ([pscustomobject]@{ id = (IdOf $code); name = $name; pretty = (Pretty $code); d = (Seal (CodeKey $code) $plain); date = (Get-Date -Format 'yyyy-MM-dd HH:mm')
                active = $true; phone = $phone; mail = $mail; mod = (Now-Ms); del = $false; x = $until; adm = $false })
            $L.users = @($nu) + @($L.users); $L.cfg.server = $server
            $script:newId = $nu.id
        }
        Check-Live
    } "הקוד של $name פורסם. הוא יעבוד בטלוויזיה בתוך כמה דקות."
    $pass = $null
    if ($script:newId) { $script:sel = $script:newId; Refresh-UI }
}
# S-553 2026-12-14 (Claude): custom expiry, a number of days or an exact end date (same as the phone Admin).
# Returns the end time (epoch seconds) or $null when nothing valid was given. Days count from $base; a date ends at 23:59:59.
function Get-CustomExpiry([string]$days, $date, [int64]$base) {
    $days = $days.Trim()
    if ($days -and $date) { return $null }
    if ($days) {
        $n = 0
        if (-not [int]::TryParse($days, [ref]$n) -or $n -lt 1 -or $n -gt 3650) { return $null }
        return [DateTimeOffset]::FromUnixTimeSeconds($base).AddDays($n).ToUnixTimeSeconds()
    }
    if (-not $date -or ([datetime]$date).Date -lt (Get-Date).Date) { return $null }
    return ([DateTimeOffset]([datetime]$date).Date.AddDays(1).AddSeconds(-1)).ToUnixTimeSeconds()
}
function Ask-CustomExpiry([int64]$base, $owner) {
    $d = New-Dialog 'תוקף מותאם אישית'; if ($owner) { $d.win.Owner = $owner }
    $d.base = $base
    $d.n = Add-Box $d "מספר ימים (נספר מ-$(Day $base))" '' $true $false
    [void](Add-Text $d 'או תאריך סיום מדויק' $null)
    $dp = New-Object Windows.Controls.DatePicker; $dp.DisplayDateStart = (Get-Date).Date; $dp.Margin = (New-Object Windows.Thickness(0,0,0,10)); $dp.Foreground = Brush '#000000'; $dp.Background = Brush '#FFFFFF'
    [void]$d.panel.Children.Add($dp); $d.dp = $dp
    $d.err = Add-Text $d '' $Red
    [void](Add-Btn $d 'שמור' $true { param($x)
            $t = Get-CustomExpiry $x.n.Text $x.dp.SelectedDate $x.base
            if ($null -eq $t) { $x.err.Text = 'מלא רק אחד: מספר ימים (1 עד 3650), או תאריך מהיום והלאה.' } else { Close-Dlg $x $t } })
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog(); return $d.result
}
# The expiry choices. $current = the account's end time now (0 = none). Returns the new end time, 0 = no limit, $null = cancelled.
function Choose-Expiry($title, [int64]$current, $owner) {
    $now = Now-S; $base = [Math]::Max($now, $current)
    $d = New-Dialog $title; if ($owner) { $d.win.Owner = $owner }
    $d.base = $base
    [void](Add-Text $d $(if ($current -gt 0) { if ($current -gt $now) { "עכשיו: עד $(Day $current). הארכה נספרת מהתאריך הזה." } else { "פג ב-$(Day $current). נספר מהיום." } } else { 'עכשיו: ללא הגבלה.' }) $null)
    foreach ($o in @(@(1, 'חודש'), @(3, '3 חודשים'), @(6, 'חצי שנה'), @(12, 'שנה'))) {
        $t = [DateTimeOffset]::FromUnixTimeSeconds($base).AddMonths($o[0]).ToUnixTimeSeconds()
        $b = Add-Btn $d "$($o[1]) (עד $(Day $t))" $false { param($x, $v) Close-Dlg $x $v }
        $b.Tag.v = $t
    }
    [void](Add-Btn $d 'מותאם אישית (ימים או תאריך)' $false { param($x) $t = Ask-CustomExpiry $x.base $x.win; if ($null -ne $t) { Close-Dlg $x $t } })
    $b = Add-Btn $d 'ללא הגבלה' $false { param($x) Close-Dlg $x 0 }
    if ($current -gt $now) { $b = Add-Btn $d 'סיים היום' $false { param($x) Close-Dlg $x (Now-S) } $Red }
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    return $d.result
}
function Pick-Expiry($u) {
    $t = Choose-Expiry "תוקף החשבון של $($u.name)" ([int64]$u.x) $null
    if ($null -eq $t) { return }
    $until = [int64]$t; $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; $x.x = $until; $x.mod = Now-Ms } } $(if ($until -gt 0) { "$nm בתוקף עד $(Day $until)." } else { "ל-$nm אין תאריך סיום." })
}
# S-385 2026-11-09 (Claude, thread "Build NOVA app for Windows"): Roni: one device streams per code; more devices at once only when set here (same as the phone Admin).
function Pick-Screens($u) {
    $d = New-Dialog "מסכים בו-זמנית ל-$($u.name)"
    [void](Add-Text $d 'כמה מכשירים יכולים לצפות בערוצים ובסרטים באותו זמן עם הקוד הזה. מכשיר נוסף יראה "הקוד משדר במכשיר אחר" ויוכל להעביר אליו את הצפייה.' $null)
    $cur = [Math]::Max(1, [int]$u.k)
    foreach ($n in 1..5) {
        $t = $(if ($n -eq 1) { 'מסך אחד' } else { "$n מסכים" }) + $(if ($n -eq $cur) { '  ✓ עכשיו' } else { '' })
        $b = Add-Btn $d $t ($n -eq $cur) { param($x, $v) Close-Dlg $x $v }
        $b.Tag.v = $n
    }
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($null -eq $d.result) { return }
    $k = [int]$d.result; $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; if ($x.PSObject.Properties['k']) { $x.k = $(if ($k -gt 1) { $k } else { 0 }) } else { $x | Add-Member -NotePropertyName k -NotePropertyValue $(if ($k -gt 1) { $k } else { 0 }) }; $x.mod = Now-Ms } } $(if ($k -gt 1) { "${nm}: עד $k מסכים בו-זמנית." } else { "${nm}: מסך אחד בלבד." })
}
# S-391 (Roni, 2026-11-14): approve / block one device that is open on a code. The relay keeps the rule (/rule/<code tag>); a blocked device gets no stream.
function Rule-Post($u, $dv, $rule) { return (Post-One ($RelayHost + 'rule/' + (Code-Tag (Normalize $u.pretty))) ("$rule|" + [string]$dv.dev)) }
function Apply-Rule($i, $rule, $dlg) {
    $dv = @($script:ruleDevs)[$i]; if (-not $dv) { return }
    if (Rule-Post $script:ruleUser $dv $rule) { Say $(switch ($rule) { 'ok' { 'המכשיר אושר. ההתראה עליו לא תחזור.' } 'block' { 'המכשיר נחסם. הצפייה בו נעצרת.' } default { 'הכלל בוטל.' } }) } else { Say 'השליחה נכשלה. כדאי לבדוק את האינטרנט ולנסות שוב.' }
    Close-Dlg $dlg $null
}
function Show-DevRules($u) {
    $ds = @($script:devices[$u.id] | Where-Object { $_ }); if ($ds.Count -lt 1) { return }
    $script:ruleUser = $u; $script:ruleDevs = $ds
    $d = New-Dialog "מכשירים על הקוד של $($u.name)"
    for ($i = 0; $i -lt $ds.Count; $i++) {
        $dv = $ds[$i]; $id4 = ([string]$dv.dev); $id4 = $id4.Substring(0, [Math]::Min(4, $id4.Length))
        $st = ''; if ($dv.rule -eq 'ok') { $st = ' · ✅ מאושר' } elseif ($dv.rule -eq 'block') { $st = ' · ⛔ חסום' }
        [void](Add-Text $d ($(if ($dv.tv) { '📺 ' } else { '📱 ' }) + $(if ($dv.model) { $dv.model } else { 'מכשיר' }) + " · $id4" + $st) $null)
        if (-not $dv.rule) {
            [void](Add-Btn $d 'אשר' $true ([scriptblock]::Create("param(`$x) Apply-Rule $i 'ok' `$x")))
            [void](Add-Btn $d 'חסום' $false ([scriptblock]::Create("param(`$x) Apply-Rule $i 'block' `$x")))
        } else { [void](Add-Btn $d 'בטל' $false ([scriptblock]::Create("param(`$x) Apply-Rule $i 'clear' `$x"))) }
    }
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
}
function Show-Reveal($u) {
    $rc = Reveal-Code $u.pretty
    $msg = "SUPER NOVA: קוד להצגת פרטים בטלוויזיה: $rc`nבטלוויזיה: הגדרות > חשבון > הצג פרטים, ולהקיש את הקוד. הקוד בתוקף כ-10 דקות."
    $d = New-Dialog 'קוד להצגת פרטים'
    $c = Add-Text $d $rc $Gold; $c.FontSize = 40; $c.FontWeight = [Windows.FontWeights]::Bold; $c.FlowDirection = 'LeftToRight'; $c.HorizontalAlignment = 'Center'
    [void](Add-Text $d "בטלוויזיה של $($u.name): הגדרות > חשבון > הצג פרטים, ולהקיש את הקוד. בתוקף כ-10 דקות." $null)
    $d.msg = $msg; $d.phone = $u.phone; $d.name = $u.name
    if ($u.phone) { [void](Add-Btn $d 'שלח בוואטסאפ' $true { param($x) Start-Process ('https://wa.me/' + (Wa-Number $x.phone) + '?text=' + [Uri]::EscapeDataString($x.msg)) }) }
    [void](Add-Btn $d 'העתק הודעה' $false { param($x) [Windows.Clipboard]::SetText($x.msg); Say "הקוד ל-$($x.name) הועתק." })
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
}
# S-158 2026-10-29 (Claude Opus 5.5, thread "קרא md שנמשיך מאותה נקודה"): the message log, newest first ($uid = one user's messages only).
function Show-MsgLog($uid) {
    $names = @{}; foreach ($u in $script:users) { $names[$u.id] = $u.name }
    $list = @(@($script:msgs) | Where-Object { -not $uid -or $_.to -contains $uid })
    $d = New-Dialog $(if ($uid) { "ההודעות של $($names[$uid])" } else { 'יומן הודעות' })
    if ($list.Count) {   # S-167 / S-393: delete every message shown here, button on top (Roni 2026-11-14)
        $d.all = $list
        [void](Add-Btn $d "🗑 מחק הכול ($($list.Count))" $false { param($x)
            if (Confirm 'מחיקת כל ההודעות' "למחוק $(@($x.all).Count) הודעות מהיומן?`nהודעות שעוד לא הופיעו על המסך גם לא יופיעו.") { Delete-Msgs $x.all; Close-Dlg $x $null } } $Red)
    }
    $sv = New-Object Windows.Controls.ScrollViewer; $sv.MaxHeight = 480; $sv.VerticalScrollBarVisibility = 'Auto'
    $box = New-Object Windows.Controls.StackPanel; $sv.Content = $box; [void]$d.panel.Children.Add($sv)
    function T($text, $color, $size, $bold) { $t = New-Object Windows.Controls.TextBlock; $t.Text = $text; $t.TextWrapping = 'Wrap'; $t.FontSize = $size; $t.Foreground = Brush $color; if ($bold) { $t.FontWeight = [Windows.FontWeights]::Bold }; return $t }
    if (-not $list.Count) { [void]$box.Children.Add((T 'אין הודעות ביומן.' $Muted 14 $false)) }
    foreach ($g in $list) {
        $b = New-Object Windows.Controls.Border; $b.Background = Brush '#0B0D12'; $b.CornerRadius = 12; $b.Padding = (New-Object Windows.Thickness(12,10,12,10)); $b.Margin = (New-Object Windows.Thickness(0,0,0,10))
        $p = New-Object Windows.Controls.StackPanel; $b.Child = $p
        $to = $(if ($g.all) { "לכל המשתמשים ($(@($g.to).Count))" } else { (@($g.to) | ForEach-Object { $(if ($names.ContainsKey($_)) { $names[$_] } else { 'משתמש שנמחק' }) }) -join ', ' })
        [void]$p.Children.Add((T ("$(When $g.at)" + $(if ($g.via) { " · מה$($g.via)" } else { '' }) + " · $to") $Muted 12 $false))
        $tx = T $g.text '#FFFFFF' 14 $false; $tx.Margin = (New-Object Windows.Thickness(0,4,0,4)); [void]$p.Children.Add($tx)
        $one = $(if ($uid) { $uid } elseif (@($g.to).Count -eq 1) { @($g.to)[0] } else { $null })
        if ($one) { $st = Msg-State $g $one; [void]$p.Children.Add((T $st[1] $st[0] 12 $true)) }
        else {
            [void]$p.Children.Add((T (Msg-Counts $g) $Gold 12 $true))
            foreach ($id in @(@($g.to) | Sort-Object { if ($g.ok.Contains($_)) { 2 } elseif ($g.seen.Contains($_)) { 1 } else { 0 } })) {
                $st = Msg-State $g $id; [void]$p.Children.Add((T ("$(if ($names.ContainsKey($id)) { $names[$id] } else { 'משתמש שנמחק' }): $($st[1])") $st[0] 12 $false))
            }
        }
        # S-166: delete from the shared log; screens that did not show it yet will not show it
        $del = New-Object Windows.Controls.Button; $del.Content = '🗑 מחק'; $del.Style = $win.FindResource('Ghost'); $del.HorizontalAlignment = 'Left'; $del.Margin = (New-Object Windows.Thickness(0,6,0,0))
        $del.Tag = @{ g = $g; d = $d }
        $del.Add_Click({ param($s) $t = $s.Tag
            if (Confirm 'מחיקת הודעה' "למחוק את ההודעה מהיומן?`nאם היא עוד לא הופיעה על המסך, היא גם לא תופיע.") { Delete-Msg $t.g; $t.d.reopen = $true; $t.d.win.Close() } })
        [void]$p.Children.Add($del)
        [void]$box.Children.Add($b)
    }
    [void](Add-Text $d 'אישור מגיע רק מטלוויזיות עם NOVA מעודכנת. הודעות מלפני העדכון לא ביומן.' $null)
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($d.reopen) { Show-MsgLog $uid }   # S-166: after a delete
}
# S-609 (Roni): a delete only marks the user, so a deleted user can come back with the same code.
function Show-Deleted {
    $d = New-Dialog 'משתמשים שנמחקו'
    $sv = New-Object Windows.Controls.ScrollViewer; $sv.MaxHeight = 480; $sv.VerticalScrollBarVisibility = 'Auto'
    $box = New-Object Windows.Controls.StackPanel; $sv.Content = $box; [void]$d.panel.Children.Add($sv)
    $d.box = $box
    $gone = @($script:users | Where-Object { $_.del } | Sort-Object -Property @{ Expression = { [int64]$_.mod }; Descending = $true })
    if (-not $gone.Count) { [void](Add-Text @{ panel = $box } 'אין משתמשים שנמחקו.' $null) }
    foreach ($u in $gone) {
        $at = [DateTimeOffset]::FromUnixTimeMilliseconds([int64]$u.mod).ToLocalTime().ToString('dd/MM/yyyy')
        [void](Add-Text @{ panel = $box } "$($u.name) · קוד $($u.pretty) · נמחק $at$(if ($u.phone) { " · $($u.phone)" })" '#EDEDF2')
        if (@($script:users | Where-Object { -not $_.del -and $_.name -eq $u.name }).Count) {
            [void](Add-Text @{ panel = $box } 'יש כבר משתמש פעיל בשם הזה (אולי קוד חדש). שחזור יחזיר גם את הקוד הישן.' '#F0A04B')
        }
        $b = Add-Btn @{ panel = $box; win = $d.win } "♻ שחזר את $($u.name)" $false { param($x, $u)
            if (-not (Confirm 'שחזור משתמש' "לשחזר את $($u.name)? הקוד $($u.pretty) יחזור לעבוד.")) { return }
            $id = $u.id; $nm = $u.name
            Work { Change { param($L) $f = Find $L.users $id; $f.del = $false; $f.active = $true; $f.mod = Now-Ms }; Check-Live } "$nm שוחזר. אם הטלוויזיה שלו מבקשת קוד, מזינים את אותו קוד."
            $x.win.Close()
        }
        $b.Tag.v = $u
        $b.Margin = (New-Object Windows.Thickness(0,0,0,14))
    }
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
}

# S-166: removes a message from the shared log and clears it ("m" / "mi") from every entry that still carries it.
function Delete-Msg($g) { Delete-Msgs @($g) }
# S-167: the same for a list ("מחק הכול")
function Delete-Msgs($gs) {
    $ids = @(@($gs) | ForEach-Object { [string]$_.id }); $to = @(@($gs) | ForEach-Object { @($_.to) } | Select-Object -Unique)
    if (-not $ids.Count) { return }
    $ok = $(if ($ids.Count -eq 1) { 'ההודעה נמחקה.' } else { "$($ids.Count) הודעות נמחקו." })
    Work { Change { param($L)
        foreach ($x in @($L.users)) { if ($to -contains $x.id) { $o = Open-Entry $x; if ($o -and $ids -contains [string](Prop $o 'mi' '')) { $x.d = Reseal $x @{ m = ''; mi = '' }; $x.mod = Now-Ms } } }
        $L.msgs = @(@($L.msgs) | Where-Object { $ids -notcontains [string]$_.id }) } } $ok
}
# S-399 (Roni 2026-11-14: "a real report from every machine NOVA is installed on, in real time"): every device the relay knows, whatever its code. Updates every time it is opened; the list itself refreshes every 30 s.
function Show-AllDevices {
    $names = @{}; foreach ($u in @($script:users | Where-Object { -not $_.del })) { $names[(Code-Tag (Normalize $u.pretty))] = $u.name }
    $nowS = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    $list = @($script:allRelay)
    $lines = @()
    foreach ($x in $list) {
        $q = [Math]::Max(0, $nowS - $x.at); $ago = $(if ($q -lt 90) { "$q שנ'" } elseif ($q -lt 3600) { "$([int][Math]::Floor($q / 60)) דק'" } else { "$([int][Math]::Floor($q / 3600)) שע'" })
        $st = $(if ($x.online -and $x.playing) { '🟢 צופה עכשיו' } elseif ($x.online) { '🟡 פתוח, לא צופה' } elseif ($x.closed) { '⚪ NOVA סגורה' } else { '⚪ לא מדווח' })
        $who = $(if ($names.ContainsKey($x.tag)) { $names[$x.tag] } else { 'לא משויך לקוד ברשימה' })
        $li = ''; foreach ($kv in $x.info.Split(';')) { if ($kv.StartsWith('li=')) { $li = " · פנימי $($kv.Substring(3))" } }
        $lines += ($(if ($x.tv) { '📺 ' } else { '📱 ' }) + $(if ($x.model) { $x.model } else { 'מכשיר' }) + " · $who`n   $st · עודכן לפני $ago · גרסה $($x.ver)$li" + $(if ($x.ip) { " · חיצוני $($x.ip)" } else { '' }))
    }
    $d = New-Dialog "כל המכשירים בזמן אמת ($(@($list | Where-Object { $_.online }).Count) פעילים מתוך $($list.Count))"
    $t = New-Object Windows.Controls.TextBox; $t.IsReadOnly = $true; $t.TextWrapping = 'Wrap'; $t.VerticalScrollBarVisibility = 'Auto'; $t.Height = 460; $t.Width = 640
    $t.FontSize = 13; $t.Background = Brush '#0B0D12'; $t.Foreground = Brush '#EDEDF2'
    $t.Text = $(if ($lines.Count) { $lines -join "`r`n`r`n" } else { 'אין דיווחים מהשרת.' })
    [void]$d.panel.Children.Add($t)
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
}
# S-470 (Roni 2026-11-19, thread NOVA YouTube + freeze): per channel, stream ids (sid) seen in World channels ("all") against the other lists (Favourites); log context "<scope> n<count> i<idx> g<gen> sid<id>" (NOVA 463 and up).
function Sid-Report {
    $world = @{}; $other = @{}
    foreach ($l in @($script:crash.logs)) {
        $c = [regex]::Match([string]$l.x, 'channel (\d+)'); $m = [regex]::Match([string]$l.x, '(\S+) n\d+ i\d+ g\d+ sid(\d+)')
        if (-not $c.Success -or -not $m.Success) { continue }
        $n = [int]$c.Groups[1].Value; $tab = $(if ($m.Groups[1].Value -eq 'all') { $world } else { $other })
        if (-not $tab.ContainsKey($n)) { $tab[$n] = @() }
        if ($tab[$n] -notcontains $m.Groups[2].Value) { $tab[$n] += $m.Groups[2].Value }
    }
    $out = @()
    foreach ($n in (@($world.Keys) + @($other.Keys) | Sort-Object -Unique)) {
        $w = @($world[$n] | Sort-Object); $o = @($other[$n] | Sort-Object)
        if (-not $w.Count -or -not $o.Count) { $out += @{ t = "⚪ ערוץ ${n}: רק ב$(if ($w.Count) { 'עולם' } else { 'מועדפים' }) (sid $((@($w) + @($o)) -join ',')), אין עם מה להשוות"; bad = $false } }
        elseif (($w -join ',') -eq ($o -join ',')) { $out += @{ t = "🟢 ערוץ ${n}: אותו sid $($w -join ',')"; bad = $false } }
        else { $out += @{ t = "🔴 ערוץ ${n}: מועדפים sid $($o -join ','), עולם sid $($w -join ','): זרמים שונים"; bad = $true } }
    }
    if (-not $out.Count) { $out = @(@{ t = 'אין עדיין יומנים עם sid (רק מגרסה 463 של NOVA).'; bad = $false }) }
    return $out
}
function Show-Crashes {
    $d = New-Dialog 'יומנים מהטלוויזיות'
    if (@($script:crash.logs).Count -eq 0) { [void](Add-Text $d 'אין יומנים.' $null) }
    else {
        # S-499 (Roni 2026-11-25): one tap copies ALL the logs (every entry, newest first, with time) to paste to Claude
        [void](Add-Btn $d '📋 העתק את כל היומנים (הכול בבת אחת)' $false { param($x) $all = ((@($script:crash.logs) | ForEach-Object { (When $_.t) + "`r`n" + $_.x }) -join "`r`n`r`n──────────`r`n`r`n"); [Windows.Clipboard]::SetText("NOVA - $(@($script:crash.logs).Count) יומנים`r`n`r`n" + $all); Say "כל $(@($script:crash.logs).Count) היומנים הועתקו. אפשר להדביק ל-Claude." })
        [void](Add-Btn $d '🗑 נקה את כל היומנים' $false { param($x) $script:crash.logs = @(); Save-Crash; Close-Dlg $x $null } $Red)
        $t = New-Object Windows.Controls.TextBox; $t.IsReadOnly = $true; $t.TextWrapping = 'Wrap'; $t.VerticalScrollBarVisibility = 'Auto'; $t.Height = 420; $t.Width = 580
        $t.FlowDirection = 'LeftToRight'; $t.FontFamily = 'Consolas'; $t.FontSize = 12; $t.Background = Brush '#0B0D12'; $t.Foreground = Brush '#DDDDDD'
        $t.Text = ((@($script:crash.logs) | ForEach-Object { (Log-Head $_) + "`r`n" + $_.x }) -join "`r`n`r`n──────────`r`n`r`n")
        [void]$d.panel.Children.Add($t); $d.t = $t
        [void](Add-Btn $d '🔎 השווה sid: מועדפים מול עולם' $false { param($x) foreach ($r in (Sid-Report)) { [void](Add-Text $x $r.t $(if ($r.bad) { $Red } else { $null })) } })
        [void](Add-Btn $d '📋 השווה sid והעתק ל-Claude' $false { param($x) [Windows.Clipboard]::SetText("NOVA sid מועדפים מול עולם:`r`n" + ((Sid-Report | ForEach-Object { $_.t }) -join "`r`n")); Say 'תוצאת ה-sid הועתקה. אפשר להדביק ל-Claude.' })
        foreach ($l in @($script:crash.logs)) { # S-156: fixed - hide this log for good
            $b = Add-Btn $d ('✓ טופל - הסתר את היומן מ-' + (When $l.t)) $false {
                param($x, $v)
                $script:crash.logs = @($script:crash.logs | Where-Object { [int64]$_.t -ne [int64]$v.t })
                $script:crash.handled = @(@($script:crash.handled) + [int64]$v.t | Select-Object -Last 200)
                Save-Crash; $v.btn.Visibility = 'Collapsed'
                $x.t.Text = ((@($script:crash.logs) | ForEach-Object { (Log-Head $_) + "`r`n" + $_.x }) -join "`r`n`r`n──────────`r`n`r`n")
                if (@($script:crash.logs).Count -eq 0) { Close-Dlg $x $null }
            } $Green
            $b.Tag.v = @{ t = $l.t; btn = $b }
        }
    }
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    $script:crash.read = [int64](@($script:crash.logs | ForEach-Object { [int64]$_.t }) + @(0) | Measure-Object -Maximum).Maximum; Save-Crash
    $win.Title = "SUPER NOVA · ניהול · גרסה $PcVersion"
    [void]$d.win.ShowDialog(); Refresh-UI
}
function Show-Settings {
    $d = New-Dialog 'הגדרות'
    $d.c = Add-Box $d 'מספר Downloader (קוד קצר מ-go.aftvnews.com)' $script:cfg.dlcode $true $false
    $d.l = Add-Box $d 'קישור ההורדה המלא (למקרה שאין מספר)' $(if ($script:cfg.link) { $script:cfg.link } else { $DefaultLink }) $true $false
    [void](Add-Text $d $(if (Test-Path $keyFile) { 'מפתח GitHub שמור במחשב (מוצפן). להחלפה: הדבק חדש.' } else { 'אין מפתח GitHub עדיין.' }) $null)
    $k = New-Object Windows.Controls.PasswordBox; $k.FlowDirection = 'LeftToRight'; $k.Margin = (New-Object Windows.Thickness(0,0,0,10)); $k.Padding = (New-Object Windows.Thickness(10,7,10,7)); $k.Background = Brush '#151923'; $k.Foreground = Brush '#FFFFFF'; [void]$d.panel.Children.Add($k); $d.k = $k
    [void](Add-Text $d $(if (Test-Path $syncFile) { 'סיסמת סנכרון שמורה (מוצפנת). להחלפה: הקלד חדשה.' } else { 'סיסמת סנכרון: אותה סיסמה כמו באפליקציה בטלפון (לפחות 10 תווים).' }) $null)
    $s = New-Object Windows.Controls.PasswordBox; $s.FlowDirection = 'LeftToRight'; $s.Margin = (New-Object Windows.Thickness(0,0,0,10)); $s.Padding = (New-Object Windows.Thickness(10,7,10,7)); $s.Background = Brush '#151923'; $s.Foreground = Brush '#FFFFFF'; [void]$d.panel.Children.Add($s); $d.s = $s
    [void](Add-Btn $d 'שמור' $true { param($x) Close-Dlg $x 'ok' })
    [void](Add-Btn $d 'פתח את דף יצירת המפתח' $false { param($x) Start-Process 'https://github.com/settings/personal-access-tokens/new' })
    [void](Add-Btn $d 'פתח את אתר המספרים' $false { param($x) [Windows.Clipboard]::SetText($x.l.Text); Start-Process 'https://go.aftvnews.com/'; Say 'קישור ההורדה הועתק. הדבק אותו באתר שנפתח.' })
    [void](Add-Text $d "איך יוצרים מפתח GitHub (פעם אחת):`n1. לחץ `"פתח את דף יצירת המפתח`".`n2. Token name: NOVA. Expiration: הכי ארוך שיש.`n3. Repository access: Only select repositories ובחר nova-access.`n4. Permissions: Contents = Read and write.`n5. לחץ Generate token, העתק, הדבק כאן ולחץ שמור.`n`nהמפתח והסיסמה נשמרים מוצפנים במחשב הזה בלבד." $null)
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($d.result -ne 'ok') { $d.k.Clear(); $d.s.Clear(); return }
    if ($d.k.Password) { Set-Content $keyFile (Protect $d.k.Password.Trim()) }
    if ($d.s.Password) {
        if ($d.s.Password.Length -lt 10) { Say 'סיסמת הסנכרון קצרה מדי: לפחות 10 תווים.'; $d.k.Clear(); $d.s.Clear(); return }
        Set-Content $syncFile (Protect $d.s.Password); $script:akeyFor = $null
    }
    $d.k.Clear(); $d.s.Clear()
    $dl = $d.c.Text.Trim(); $ln = $d.l.Text.Trim()
    if (-not (Ready)) { Say 'נשמר. עדיין חסר מפתח GitHub או סיסמת סנכרון.'; return }
    if ($dl -ne $script:cfg.dlcode -or ($ln -and $ln -ne $script:cfg.link)) {
        Work { Change { param($L) $L.cfg.dlcode = $dl; if ($ln) { $L.cfg.link = $ln } } } 'נשמר.'
    }
    Load-All
}

# ── events ───────────────────────────────────────────────────────────────────
$ui.List.Add_SelectionChanged({ if ($script:refreshing) { return }; $s = $ui.List.SelectedItem; if ($s) { $script:sel = $s.Id }; Show-Card })
$ui.Search.Add_TextChanged({ $ui.SearchHint.Visibility = $(if ($ui.Search.Text) { 'Collapsed' } else { 'Visible' }); Refresh-UI })
$ui.BNew.Add_Click({ if (Ready) { New-User } else { Show-Settings } })
$ui.BAll.Add_Click({ $t = Ask 'הודעה לכל המשתמשים' 'ההודעה תופיע על המסך של כל המשתמשים הפעילים.' '' $false $true 'שלח'; if ($t) { Send-Message (Shown-Users) $t } })
$ui.BCrash.Add_Click({ Show-Crashes })
$ui.BLog.Add_Click({ Show-MsgLog $null })   # S-158
$ui.BMsgLog.Add_Click({ $u = Cur; if ($u) { Show-MsgLog $u.id } })
$ui.BRefresh.Add_Click({ Load-All })
$ui.BDeleted.Add_Click({ if (Ready) { Show-Deleted } else { Show-Settings } })   # S-609
$ui.BSettings.Add_Click({ Show-Settings })
$ui.BAllDev.Add_Click({ Show-AllDevices })   # S-399
$ui.BUpdate.Add_Click({ Say 'בודק עדכון...'; Check-SelfUpdate $false $true })   # S-165
$ui.BWhats.Add_Click({ $u = Cur; if ($u) { Send-Whats $u '' } })
$ui.BMail.Add_Click({ $u = Cur; if ($u) { Send-Mail $u '' } })
$ui.BCopy.Add_Click({ $u = Cur; if ($u) { [Windows.Clipboard]::SetText((Invite-Text $u)); Invited $u 'העתקה'; Say "ההודעה ל-$($u.name) הועתקה."; Show-Card } })
$ui.BRemind.Add_Click({
    $u = Cur; if (-not $u) { return }
    Invited $u 'תזכורת'
    if ($u.phone) { Send-Whats $u 'תזכורת: ' } elseif ($u.mail) { Send-Mail $u 'תזכורת: ' } else { Send-Whats $u 'תזכורת: ' }
})
$ui.BShared.Add_Click({ $u = Cur; if ($u) { Send-Message @($u) $SharedText } })
$ui.BDevRules.Add_Click({ $u = Cur; if ($u) { Show-DevRules $u } })
$ui.BDevCopy.Add_Click({ $u = Cur; if ($u) { $ds = @($script:devices[$u.id] | Where-Object { $_ }); if ($ds.Count) { [Windows.Clipboard]::SetText((($ds | ForEach-Object { (@("$(if ($_.tv) { '📺' } else { '📱' }) $(if ($_.model) { $_.model } else { 'מכשיר' }) · מזהה $(([string]$_.dev).Substring(0, [Math]::Min(4, ([string]$_.dev).Length)))$(if ($_.playing) { ' · צופה' } else { '' })") + @(Dev-Detail $_ $false)) -join "`n" }) -join "`n`n")); Say 'פרטי המכשירים הועתקו. אפשר להדביק ל-Claude.' } } })
$ui.BMsg.Add_Click({ $u = Cur; if (-not $u) { return }; $t = Ask "הודעה למסך של $($u.name)" 'ההודעה תופיע על המסך שלו (טלוויזיה, טלפון, טאבלט).' '' $false $true 'שלח'; if ($t) { Send-Message @($u) $t } })
$ui.BRestart.Add_Click({
    $u = Cur; if (-not $u) { return }
    if (-not (Confirm "להפעיל מחדש את NOVA אצל $($u.name)?" 'NOVA תיסגר ותיפתח מחדש תוך דקה, אם היא פתוחה עכשיו. אם היא סגורה - לא יקרה כלום.')) { return }
    if (Ntfy-Post (Cmd-Topic (Normalize $u.pretty)) 'restart') { Say "נשלח. NOVA של $($u.name) תופעל מחדש תוך דקה (אם היא פתוחה)." } else { Say 'השליחה נכשלה. כדאי לבדוק את האינטרנט ולנסות שוב.' }
})
$ui.BClose.Add_Click({
    $u = Cur; if (-not $u) { return }
    if (-not (Confirm "לסגור את NOVA אצל $($u.name)?" 'NOVA תיסגר לגמרי אצלו תוך דקה ולא תיפתח מחדש (גם הנגן ברקע ייעצר). אם היא סגורה - לא יקרה כלום.')) { return }
    if (Ntfy-Post (Cmd-Topic (Normalize $u.pretty)) 'close') { Say "נשלח. NOVA של $($u.name) תיסגר תוך דקה (אם היא פתוחה)." } else { Say 'השליחה נכשלה. כדאי לבדוק את האינטרנט ולנסות שוב.' }
})
# S-498 (Roni): "update" command, one user or everyone. The TV downloads the new build; the viewer presses Install once. A NOVA from before S-498 ignores it.
# S-607 2027-01-01 (Claude Sonnet 5.6, Roni): send an update: optional (the viewer may say "not now") or required (NOVA stops until updated). Same as the phone.
function Send-Optional($targets) {
    $us = @($targets | Where-Object { $_.active -and -not $_.del })
    if (-not $us.Count) { Say 'אין משתמשים פעילים.'; return }
    Say 'שולח...'; Pump
    $ok = 0; foreach ($u in $us) { if (Ntfy-Post (Cmd-Topic (Normalize $u.pretty)) 'update') { $ok++ } }
    if ($ok -eq $us.Count) { Say "נשלח ל-$ok משתמשים. מי שפתוח אצלו NOVA יקבל הצעה לעדכן ויוכל לבחור `"לא עכשיו`"." } else { Say "נשלח ל-$ok מתוך $($us.Count). כדאי לבדוק את האינטרנט ולנסות שוב." }
}
function Send-Forced($targets, [int]$days, [string]$text) {
    $ids = @($targets | Where-Object { $_.active -and -not $_.del } | ForEach-Object { $_.id })
    if (-not $ids.Count) { Say 'אין משתמשים פעילים.'; return }
    # read now: a newer build may have been published since Admin opened
    try { $v = [int](Invoke-RestMethod -Uri ("https://raw.githubusercontent.com/$Repo/main/version.json?t=" + (Now-Ms)) -TimeoutSec 15).versionCode } catch { $v = 0 }
    if ($v -le 0) { Say 'לא הצלחתי לבדוק מה הגרסה האחרונה. בדוק את האינטרנט ונסה שוב.'; return }
    $from = (Now-S) + $days * 86400
    $ok = "עדכון חובה לגרסה $($v - 1) נשלח ל-$($ids.Count) משתמשים. " + $(if ($days -eq 0) { 'הוא יחסום בפתיחה הבאה של NOVA.' } else { "הוא יחסום בעוד $days ימים." })
    Work { Change { param($L) foreach ($x in $L.users) { if ($ids -contains $x.id) { $x.d = Reseal $x @{ fv = "$v"; fd = "$from"; ft = $text.Trim() }; $x.fv = $v; $x.fd = $from; $x.mod = Now-Ms } } } } $ok
}
function Cancel-Forced($targets) {
    $ids = @($targets | Where-Object { $_.fv -gt 0 -and -not $_.del } | ForEach-Object { $_.id })
    if (-not $ids.Count) { Say 'אין עדכון חובה פעיל.'; return }
    Work { Change { param($L) foreach ($x in $L.users) { if ($ids -contains $x.id) { $x.d = Reseal $x @{ fv = ''; fd = ''; ft = '' }; $x.fv = 0; $x.fd = 0; $x.mod = Now-Ms } } } } "עדכון החובה בוטל ל-$($ids.Count) משתמשים."
}
function Show-Update($title, $targets) {
    $d = New-Dialog $title
    [void](Add-Text $d 'עדכון רשות: הצופה יראה הצעה לעדכן ויוכל לבחור "לא עכשיו". עדכון חובה: NOVA לא תעבוד עד שיעדכן (בטלוויזיות שכבר מריצות גרסה עם עדכון חובה).' $null)
    $d.t = Add-Box $d 'משפט נוסף ללקוח בעדכון חובה (לא חובה)' '' $false $false
    [void](Add-Btn $d 'עדכון רשות' $true { param($x) Close-Dlg $x @('opt') })
    [void](Add-Btn $d 'עדכון חובה: בפתיחה הבאה' $false { param($x) Close-Dlg $x @('force', 0) })
    [void](Add-Btn $d 'עדכון חובה: אחרי יום' $false { param($x) Close-Dlg $x @('force', 1) })
    [void](Add-Btn $d 'עדכון חובה: אחרי 3 ימים' $false { param($x) Close-Dlg $x @('force', 3) })
    $forced = @($targets | Where-Object { $_.fv -gt 0 -and -not $_.del })
    if ($forced.Count) {
        $waiting = @($forced | Where-Object { (Inst-MaxVer (Journey $_)) -lt $_.fv })
        [void](Add-Text $d "עדכון חובה פעיל אצל $($forced.Count), $($waiting.Count) עדיין לא עדכנו." $null)
        [void](Add-Btn $d 'בטל את עדכון החובה' $false { param($x) Close-Dlg $x @('cancel') })
    }
    [void](Add-Btn $d 'סגור' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    $r = $d.result; if (-not $r) { return }
    switch ($r[0]) { 'opt' { Send-Optional $targets } 'force' { Send-Forced $targets $r[1] $d.t.Text } 'cancel' { Cancel-Forced $targets } }
}
$ui.BUpdateUser.Add_Click({ $u = Cur; if ($u) { Show-Update "עדכון NOVA אצל $($u.name)" @($u) } })
$ui.BUpdateAll.Add_Click({ if (-not (Ready)) { Show-Settings; return }; Show-Update 'עדכון NOVA לכל המשתמשים הפעילים' @($script:users | Where-Object { $_.active -and -not $_.del }) })
$ui.BRename.Add_Click({
    $u = Cur; if (-not $u) { return }
    $n = Ask "שם התצוגה של $($u.name)" 'השם שיופיע בטלוויזיה. הטלוויזיה תתעדכן לבד בתוך רבע שעה, או מיד בפתיחה הבאה. המשתמש יראה הודעה קצרה.' $u.name $false $false 'שמור'
    if ($null -eq $n -or -not $n.Trim()) { return }
    $n = $n.Trim(); $id = $u.id
    Work { Change { param($L) $x = Find $L.users $id; $x.name = $n; $x.d = Reseal $x @{ n = $n }; $x.mod = Now-Ms } } "השם שונה ל-$n. בטלוויזיה הוא יתעדכן לבד בתוך רבע שעה (או מיד כשפותחים את האפליקציה), עם הודעה קצרה למשתמש."
})
$ui.BLogin.Add_Click({
    $u = Cur; if (-not $u) { return }
    $d = New-Dialog "שרת, משתמש וסיסמה של $($u.name)"
    $cur = Open-Entry $u
    $d.s = Add-Box $d 'שרת' $(if ($cur) { [string](Prop $cur 's' '') } else { '' }) $true $false
    $d.u = Add-Box $d 'משתמש חדש (ריק = ללא שינוי)' '' $true $false
    $d.p = Add-Box $d 'סיסמה חדשה (ריק = ללא שינוי)' '' $true $false
    [void](Add-Text $d 'אותו קוד. הטלוויזיה תתעדכן לבד בתוך רבע שעה, או מיד בפתיחה הבאה.' $null)
    [void](Add-Btn $d 'שמור' $true { param($x) Close-Dlg $x 'ok' })
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($d.result -ne 'ok') { return }
    $nu = $d.u.Text.Trim(); $np = $d.p.Text; $d.p.Clear(); $sv = $d.s.Text.Trim().TrimEnd('/')
    if (($nu + $np) -match '[\u0590-\u05FF]') { Say 'משתמש או סיסמה הוקלדו בעברית. עבור לאנגלית (Alt+Shift) והקלד שוב.'; return }
    if ($sv -and $sv -notmatch '^http') { $sv = 'http://' + $sv }
    $set = @{ n = $u.name }; if ($sv) { $set['s'] = $sv }; if ($nu) { $set['u'] = $nu }; if ($np) { $set['p'] = $np }
    if ($set.Count -eq 1) { Say 'לא שונה כלום.'; return }
    $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; $x.d = Reseal $x $set; $x.mod = Now-Ms }; $script:grants.Clear(); Check-Live } "פרטי ההתחברות של $nm שונו. הטלוויזיה תתעדכן לבד בתוך רבע שעה, או מיד בפתיחה הבאה."
    $np = $null
})
$ui.BServerAll.Add_Click({
    if (-not (Ready)) { Show-Settings; return }
    $d = New-Dialog 'החלפת שרת לכולם'
    $d.s = Add-Box $d 'כתובת שרת חדשה' $script:cfg.server $true $false
    $d.u = Add-Box $d 'משתמש חדש אצל הספק' '' $true $false
    [void](Add-Text $d 'סיסמה חדשה אצל הספק' $null)
    $pw = New-Object Windows.Controls.PasswordBox; $pw.FlowDirection = 'LeftToRight'; $pw.Margin = (New-Object Windows.Thickness(0,0,0,10)); $pw.Padding = (New-Object Windows.Thickness(10,7,10,7)); $pw.FontSize = 15
    $pw.Background = Brush '#151923'; $pw.Foreground = Brush '#FFFFFF'; $pw.BorderBrush = Brush '#333A48'; [void]$d.panel.Children.Add($pw); $d.p = $pw
    [void](Add-Text $d 'הפרטים יוחלפו בכל הקודים (גם הכבויים), וגם יהיו ברירת המחדל למשתמש חדש. הטלוויזיות יתעדכנו לבד בתוך רבע שעה, בלי התקנה.' $null)
    [void](Add-Btn $d 'החלף לכולם' $true { param($x) Close-Dlg $x 'ok' })
    [void](Add-Btn $d 'ביטול' $false { param($x) Close-Dlg $x $null })
    [void]$d.win.ShowDialog()
    if ($d.result -ne 'ok') { $d.p.Clear(); return }
    $sv = $d.s.Text.Trim(); $nu = $d.u.Text.Trim(); $np = $d.p.Password; $d.p.Clear()
    if (-not $sv -or -not $nu -or -not $np) { Say 'חסר שרת, משתמש או סיסמה.'; return }
    if (($nu + $np) -match '[\u0590-\u05FF]') { Say 'משתמש או סיסמה הוקלדו בעברית. עבור לאנגלית (Alt+Shift) והקלד שוב.'; return }
    if ($sv -notmatch '^http') { $sv = 'http://' + $sv }
    $sv = $sv.TrimEnd('/')
    $cnt = @($script:users | Where-Object { -not $_.del }).Count
    if (-not (Confirm 'להחליף שרת, משתמש וסיסמה לכולם?' "הכתובת החדשה: $sv`n$cnt קודים יעודכנו. אי אפשר לבטל, רק להחליף שוב.")) { $np = $null; return }
    $script:srvDone = 0; $script:srvFail = 0
    Work {
        Change {
            param($L)
            $script:srvDone = 0; $script:srvFail = 0
            foreach ($x in $L.users) {
                if ($x.del) { continue }
                try { $x.d = Reseal $x @{ s = $sv; u = $nu; p = $np }; $x.mod = Now-Ms; $script:srvDone++ } catch { $script:srvFail++ }
            }
            $L.cfg.server = $sv
        }
        $script:grants.Clear(); Check-Live
        Say ("השרת הוחלף ב-$($script:srvDone) קודים" + $(if ($script:srvFail) { ", ולא הצלחתי ב-$($script:srvFail)" } else { '' }) + ". הטלוויזיות יתעדכנו לבד בתוך רבע שעה.")
    }
    $np = $null
})
$ui.BExpiry.Add_Click({ $u = Cur; if ($u) { Pick-Expiry $u } })
$ui.BScreens.Add_Click({ $u = Cur; if ($u) { Pick-Screens $u } })   # S-385
$ui.BReveal.Add_Click({ $u = Cur; if ($u) { Show-Reveal $u } })
$ui.BNewCode.Add_Click({
    $u = Cur; if (-not $u) { return }
    if (-not (Confirm "קוד חדש ל-$($u.name)?" 'הקוד הישן יפסיק לעבוד. אחרי זה שלח לו את ההודעה עם הקוד החדש.')) { return }
    $id = $u.id; $nm = $u.name; $script:newId = $null
    Work {
        Change {
            param($L)
            $x = Find $L.users $id
            $o = Open-Box (CodeKey (Normalize $x.pretty)) $x.d
            if (-not $o) { throw "לא הצלחתי לפתוח את הפרטים של $nm." }
            $code = New-Code @($L.users | ForEach-Object { $_.id })
            $n = New-U $x; $n.id = IdOf $code; $n.pretty = Pretty $code; $n.d = Seal (CodeKey $code) $o; $n.date = Get-Date -Format 'yyyy-MM-dd HH:mm'; $n.mod = Now-Ms; $n.inv = 0; $n.invVia = ''; $n.inst = 0
            $x.del = $true; $x.active = $false; $x.mod = Now-Ms
            $L.users = @($n) + @($L.users); $script:newId = $n.id
        }
        Check-Live
    } "ל-$nm יש קוד חדש. הקוד הישן הפסיק לעבוד; שלח לו את ההודעה החדשה."
    if ($script:newId) { $script:sel = $script:newId; Refresh-UI }
})
$ui.BAdmin.Add_Click({
    $u = Cur; if (-not $u) { return }
    $on = -not (Is-Admin $u); $id = $u.id; $nm = $u.name
    Work {
        Change { param($L) $x = Find $L.users $id; $x.d = Reseal $x @{ n = $x.name; a = $(if ($on) { '1' } else { '0' }) }; $x.adm = $on; if ($on) { $x.x = 0 }; $x.active = ($x.active -or $on); $x.mod = Now-Ms }
        $script:admins[$id] = $on; $script:grants.Clear()
    } $(if ($on) { "👑 $nm הוא עכשיו קוד מנהל: בלי תאריך סיום ובלי הודעות קוד משותף. הטלוויזיה תתעדכן בתוך רבע שעה." } else { "$nm חזר להיות משתמש רגיל." })
})
$ui.BOff.Add_Click({
    $u = Cur; if (-not $u) { return }
    if (-not (Confirm "לכבות את $($u.name)?" 'הטלוויזיה שלו תפסיק לעבוד.')) { return }
    $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; $x.active = $false; $x.mod = Now-Ms }; $script:live.Remove($id) } "$nm כובה. הטלוויזיה שלו תיכבה בפתיחה הבאה."
})
$ui.BOn.Add_Click({
    $u = Cur; if (-not $u) { return }
    $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; $x.active = $true; $x.mod = Now-Ms }; Check-Live } "$nm הופעל מחדש."
})
$ui.BDel.Add_Click({
    $u = Cur; if (-not $u) { return }
    if (-not (Confirm "למחוק את $($u.name) לגמרי?" 'המשתמש יימחק גם מהרשימה בטלפון.')) { return }
    $id = $u.id; $nm = $u.name
    Work { Change { param($L) $x = Find $L.users $id; $x.del = $true; $x.active = $false; $x.mod = Now-Ms } } "$nm נמחק מהרשימה."
    $script:sel = $null; Refresh-UI
})

# ── timers: finished network calls, presence + crashes every minute, server status every 5 minutes ──
$tick = New-Object Windows.Threading.DispatcherTimer; $tick.Interval = [TimeSpan]::FromMilliseconds(300)
$tick.Add_Tick({
    $doneAny = $false
    foreach ($j in @($script:jobs)) {
        if (-not $j.t.IsCompleted) { continue }
        $script:jobs.Remove($j); $doneAny = $true
        $text = $null; $script:fetchErr = $null; if ($j.t.Status -eq 'RanToCompletion') { $text = $j.t.Result } else { $script:fetchErr = Fail-Reason $j.t }
        try { & $j.done $text $j.state } catch { }
    }
    if ($doneAny -and -not $script:busy) { Refresh-UI }
})
$tick.Start()
$minute = New-Object Windows.Threading.DispatcherTimer; $minute.Interval = [TimeSpan]::FromSeconds(30)   # S-336: was 60 s
$script:minutes = 0
$minute.Add_Tick({
    if (-not (Ready) -or $script:busy) { return }
    $script:minutes++
    Check-Presence; Check-Crashes; Check-Receipts   # S-158
    if ($script:minutes % 6 -eq 0) {   # S-269: the shared list is read again (changes from the phone); S-336: ticks are 30 s now
        try {
            $r = Load-Remote
            $script:users = @(Merge-Users $r.users @($script:users)); $script:cfg = $r.cfg; $script:msgs = @($r.msgs); Save-Cache
            $script:syncOk = $true; $script:syncAt = Now-S; Refresh-UI
        } catch { $script:syncOk = $false }
        Show-Conn
    }
    if ($script:minutes % 10 -eq 0) { Check-Live }   # S-336: ticks are 30 s
    if ($script:minutes % 20 -eq 0) { Check-SelfUpdate $true }   # S-164: also while the window stays open
})
$minute.Start()

# ── updates itself from nova-access (version.json "adminPc") ─────────────────
function Check-SelfUpdate([bool]$quiet = $false, [bool]$manual = $false) {
    Fetch ("https://raw.githubusercontent.com/$Repo/main/version.json?t=" + (Now-S)) {
        param($text)
        if (-not $text) { if ($manual) { Say 'אין חיבור לבדיקת עדכון. נסה שוב.' }; return }
        try { $a = ($text | ConvertFrom-Json).adminPc } catch { return }
        if (-not $a -or [int]$a.version -le $PcVersion -or -not $a.url) {
            if ($manual) { $d0 = New-Dialog 'אין עדכון'; [void](Add-Text $d0 "הגרסה שלך היא העדכנית ביותר: $PcVersion" $null); [void](Add-Btn $d0 'סגור' $true { param($x) Close-Dlg $x $null }); [void]$d0.win.ShowDialog() }   # S-396: a card, not a status line
            return
        }
        # S-164: from the timer, never in the middle of work: no open dialog, no sync, a minute without typing / clicking
        if ($quiet -and ($script:busy -or $win.OwnedWindows.Count -gt 0 -or ((Get-Date) - $script:lastInput).TotalSeconds -lt 60)) { return }
        # S-541 (Roni 2026-12-12): silent update, no card; the message comes AFTER the restart (marker file next to the script).
        try {
            $bytes = $script:http.GetByteArrayAsync([string]$a.url).GetAwaiter().GetResult()
            $body = $utf8.GetString($bytes)
            if ($body -notmatch 'SUPER NOVA Admin \(PC\)' -or $body -notmatch '\$PcVersion = (\d+)' -or [int]$Matches[1] -ne [int]$a.version) { return }
            # S-499: never replace a working Admin with a script whose window has duplicate x:Name (it would not open)
            $xm = [regex]::Match($body, "(?s)\[xml\]\$xaml = @'\r?\n(.*?)\r?\n'@")
            $xb = [regex]::Replace($xm.Groups[1].Value, '(?s)<(ControlTemplate|DataTemplate)\b.*?</\1>', '')
            $dup = @([regex]::Matches($xb, 'x:Name="(\w+)"') | ForEach-Object { $_.Groups[1].Value } | Group-Object | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
            if ($dup.Count) { if ($manual) { Say 'הגרסה החדשה פגומה, נשארת הגרסה שלך.' }; return }
                        $me = $PSCommandPath; if (-not $me) { $me = 'C:\Projects\Streamer\tools\nova_admin.ps1' }
            Copy-Item $me ($me + '.bak') -Force
            [IO.File]::WriteAllBytes($me, $bytes)
            try { [IO.File]::WriteAllText($me + '.updated', "$PcVersion>$($a.version)") } catch { }   # S-541
            Start-Process powershell -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-STA', '-WindowStyle', 'Hidden', '-File', "`"$me`"")
            $win.Close()
        } catch { if ($manual) { Say 'העדכון נכשל. נסה שוב.' } }
    } $null
}

$win.Add_ContentRendered({
    try { [IO.File]::WriteAllText($PSCommandPath + '.ok', (Get-Date).ToString('o')) } catch { }   # S-541: tells the launcher the window opened
    try { $um = $PSCommandPath + '.updated'; if (Test-Path $um) { $t = (Get-Content $um -Raw).Trim() -split '>'; Remove-Item $um -Force; Say "עודכן אוטומטית מגרסה $($t[0]) לגרסה $($t[1])." } } catch { }   # S-541
    Load-Cache; Refresh-UI
    if (Ready) { Load-All } else { Show-Settings }
    Check-SelfUpdate
})

# desktop shortcut, once
$lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) 'NOVA Admin.lnk'
if (-not (Test-Path $lnk)) {
    try {
        $sc = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
        $sc.TargetPath = 'C:\Projects\Streamer\NOVA-Admin.cmd'; $sc.WorkingDirectory = 'C:\Projects\Streamer'
        $sc.IconLocation = 'C:\Windows\System32\imageres.dll,73'; $sc.WindowStyle = 7; $sc.Save()
    } catch { }
}

$win.ShowDialog() | Out-Null
} catch {
    [IO.File]::WriteAllText($errFile, ((Get-Date -Format s) + "`n" + $_.Exception.ToString() + "`n" + $_.InvocationInfo.PositionMessage), $utf8)
    try { [Windows.MessageBox]::Show("NOVA Admin נתקל בשגיאה. הפרטים נשמרו ב-access\admin_error.txt`n`n" + $_.Exception.Message, 'NOVA') | Out-Null } catch { }
}
