# Devleck Senior Engineer Skills - read-only Git repository health check.
#
# Looks at the local repository only: working-tree state, tracked secret-shaped files,
# large files in the tree and in history, executable bits on scripts, line-ending
# state, merged and stale branches, tags, commit-message habits, and GitHub Actions
# workflow hygiene (unpinned actions, missing permissions, pull_request_target).
# It makes no network calls and changes nothing. It never prints your e-mail address.
#
# Everything it reports is a LEAD, not a finding - confirm by reading the repository.
# Server-side settings (rulesets, secret scanning, required checks) cannot be seen from
# here: check them in GitHub Settings or with `gh api`.
#
# Usage:  .\git-hygiene.ps1 [-Path .]
# Exit:   0 no high-severity leads | 1 high-severity leads | 2 not a git repository
#
# Requires PowerShell 5.1+ and git.

param([string]$Path = '.')

$ErrorActionPreference = 'SilentlyContinue'
if (-not (Test-Path -LiteralPath $Path -PathType Container)) { Write-Host "git-hygiene: cannot enter '$Path'" -ForegroundColor Red; exit 2 }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Host "git-hygiene: git not found" -ForegroundColor Red; exit 2 }
Set-Location -LiteralPath $Path
$inside = git rev-parse --is-inside-work-tree 2>$null
if ($inside -ne 'true') { Write-Host "git-hygiene: '$((Get-Location).Path)' is not a git repository" -ForegroundColor Red; exit 2 }
Set-Location -LiteralPath (git rev-parse --show-toplevel)

$script:High = 0
function Sec([string]$t) { Write-Host ""; Write-Host $t -ForegroundColor White; Write-Host "------------------------------------------" -ForegroundColor DarkGray }
function Warn([string]$t) { Write-Host $t -ForegroundColor Yellow }
function Ok([string]$t) { Write-Host $t -ForegroundColor Green }
function Dim([string]$t) { Write-Host $t -ForegroundColor DarkGray }
function Hi([string]$t) { $script:High++; Write-Host "P1 - $t" -ForegroundColor Red }

Write-Host ""
Write-Host " Devleck - Git Hygiene" -ForegroundColor White
Write-Host " $((Get-Location).Path)"
Dim " Local checks only. Leads, not findings."

$branch = git symbolic-ref --short -q HEAD; if (-not $branch) { $branch = '(detached)' }
$default = (git symbolic-ref --short -q refs/remotes/origin/HEAD) -replace '^origin/', ''
if (-not $default) {
    git show-ref --verify --quiet refs/heads/main; if ($LASTEXITCODE -eq 0) { $default = 'main' }
    else { git show-ref --verify --quiet refs/heads/master; if ($LASTEXITCODE -eq 0) { $default = 'master' } }
}
if (-not $default) { $default = $branch }

Sec "1 - STATE"
Write-Host "  branch: $branch   default: $default   remote: $((git remote) -join ' ')"
$dirty = @(git status --porcelain).Count
if ($dirty -gt 0) { Warn "!  $dirty uncommitted/untracked change(s) - commit, stash or discard deliberately" } else { Ok "ok - working tree clean" }
$up = git rev-parse --abbrev-ref '@{u}' 2>$null
if ($up) {
    $ab = (git rev-list --left-right --count "HEAD...$up") -split '\s+'
    if ([int]$ab[0] -gt 0) { Warn "!  $($ab[0]) commit(s) ahead of $up (not pushed)" }
    if ([int]$ab[1] -gt 0) { Warn "!  $($ab[1]) commit(s) behind $up (fetch/pull)" }
} elseif ($branch -ne '(detached)') { Dim "  no upstream configured for $branch" }
if (-not (git config user.name)) { Warn "!  git user.name is not set" }
if (-not (git config user.email)) { Warn "!  git user.email is not set" }
if ($default -notin @('main', 'master')) { Dim "  default branch is '$default' (main is the convention)" }

Sec "2 - SECRET-SHAPED FILES"
$secretRe = '(^|/)(\.env($|\.)|.*\.pem$|.*\.key$|.*\.p12$|.*\.pfx$|id_rsa|id_ed25519|.*service-account.*\.json)'
$ts = git ls-files | Where-Object { $_ -match $secretRe -and $_ -notmatch 'example|sample|template' } | Select-Object -First 5
if ($ts) { Hi "secret-shaped files are TRACKED (rotate first, then clean history):"; $ts | ForEach-Object { "     $_" } } else { Ok "ok - none tracked" }
$hs = git log --all --pretty=format: --name-only --diff-filter=A | Where-Object { $_ -and $_ -match $secretRe -and $_ -notmatch 'example|sample|template' } | Sort-Object -Unique | Select-Object -First 5
if ($hs) { Hi "secret-shaped files exist in HISTORY (present in every clone):"; $hs | ForEach-Object { "     $_" }; Warn "     Order: 1 rotate  2 check provider logs  3 purge history  4 enable scanning + push protection" } else { Ok "ok - none ever added" }
if (-not (Test-Path .gitignore)) { Warn "!  no .gitignore" }
elseif (-not (Select-String -Path .gitignore -Pattern '^\.env' -Quiet)) { Warn "!  .gitignore does not cover .env" }

Sec "3 - LARGE FILES"
$big = git ls-files | ForEach-Object { $f = Get-Item -LiteralPath $_ -ErrorAction SilentlyContinue; if ($f -and -not $f.PSIsContainer -and $f.Length -gt 5MB) { [pscustomobject]@{ MB = [math]::Round($f.Length / 1MB, 1); File = $_ } } } | Sort-Object MB -Descending | Select-Object -First 5
if ($big) { Warn "!  tracked files over 5 MB (consider Git LFS or external storage):"; $big | ForEach-Object { "     $($_.MB) MB  $($_.File)" } } else { Ok "ok - no tracked file over 5 MB" }
$bh = git rev-list --objects --all | git cat-file --batch-check='%(objecttype) %(objectsize) %(rest)' | Where-Object { $_ -match '^blob (\d+) (.*)$' -and [int64]$Matches[1] -gt 10MB } | ForEach-Object { $null = $_ -match '^blob (\d+) (.*)$'; "     {0} MB  {1}" -f [math]::Round([int64]$Matches[1] / 1MB, 1), $Matches[2] } | Select-Object -First 5
if ($bh) { Warn "!  blobs over 10 MB in history (clone size):"; $bh } else { Ok "ok - no history blob over 10 MB" }

Sec "4 - EXECUTABLE BITS AND LINE ENDINGS"
$nx = git ls-files -s '*.sh' | Where-Object { $_ -notmatch '^100755' } | ForEach-Object { ($_ -split "`t")[1] } | Select-Object -First 5
if ($nx) { Warn "!  shell scripts tracked without the executable bit (CI on Linux will fail):"; $nx | ForEach-Object { "     $_" }; "     fix: git update-index --add --chmod=+x <file>" } else { Ok "ok - tracked .sh files are executable (or none)" }
if (Test-Path .gitattributes) { Ok "ok - .gitattributes present" } else { Warn "!  no .gitattributes (line endings depend on each contributor's settings)" }

Sec "5 - BRANCHES AND TAGS"
$merged = git branch --merged $default --format='%(refname:short)' | Where-Object { $_ -notin @($default, $branch, 'main', 'master', 'develop') } | Select-Object -First 10
if ($merged) { Warn "!  local branches already merged into $default (safe to delete):"; $merged | ForEach-Object { "     $_" } } else { Ok "ok - no merged local branches lingering" }
$cut = (Get-Date).AddDays(-90).ToString('yyyy-MM-dd')
$stale = git for-each-ref --sort=committerdate refs/heads --format='%(committerdate:short) %(refname:short)' | Where-Object { ($_ -split ' ')[0] -lt $cut } | Select-Object -First 5
if ($stale) { Warn "!  local branches untouched for 90+ days:"; $stale | ForEach-Object { "     $_" } }
$tag = git describe --tags --abbrev=0 2>$null
if ($tag) {
    $since = git rev-list --count "$tag..HEAD"
    Write-Host "  latest tag: $tag (+$since commit(s) since)"
    if (git tag | Where-Object { $_ -notmatch '^v?\d+\.\d+\.\d+' }) { Dim "  some tags are not SemVer-shaped" }
} else { Dim "  no tags (releases should be annotated SemVer tags: git tag -a vX.Y.Z)" }

Sec "6 - COMMIT HABITS (last 30)"
$n = [int](git rev-list --count HEAD 2>$null)
if ($n -gt 0) {
    $log = @(git log -30 --pretty=%s)
    $conv = @($log | Where-Object { $_ -match '^(feat|fix|docs|chore|refactor|test|perf|build|ci|style|revert)(\(.+\))?!?: ' }).Count
    $long = @($log | Where-Object { $_.Length -gt 72 }).Count
    $wip = @($log | Where-Object { $_ -match '^(wip|update|fix|changes?|stuff|asdf|misc|\.+)$' }).Count
    Write-Host "  subjects: $($log.Count)   conventional: $conv   over 72 chars: $long   vague one-word: $wip"
    if ($wip -gt 2) { Warn "!  several vague commit subjects - say WHAT and WHY" }
    Write-Host "  merge commits in last 30: $(@(git log -30 --merges --pretty=%h).Count)"
} else { Dim "  no commits yet" }

Sec "7 - GITHUB ACTIONS HYGIENE (static read of workflow files)"
$wfs = Get-ChildItem .github/workflows -Include *.yml, *.yaml -Recurse -ErrorAction SilentlyContinue
if ($wfs) {
    foreach ($f in $wfs) {
        $rel = ".github/workflows/$($f.Name)"
        $text = Get-Content -LiteralPath $f.FullName
        if (-not ($text | Where-Object { $_ -match '^permissions:' })) { Warn "!  $rel has no top-level 'permissions:' (token defaults may be broader than needed)" }
        $unpin = $text | Where-Object { $_ -match '^\s*-?\s*uses:\s*[^./][^@]*@' -and $_ -notmatch '@[0-9a-f]{40}(\s|$)' -and $_ -notmatch 'uses:\s*\./' } | Select-Object -First 3
        if ($unpin) { Warn "!  ${rel}: actions not pinned to a full commit SHA:"; $unpin | ForEach-Object { "     $($_.Trim())" } }
        if ($text -match 'pull_request_target') { Warn "!  $rel uses pull_request_target - never check out/execute fork code with it" }
        if (-not ($text -match 'timeout-minutes')) { Dim "  ${rel}: no timeout-minutes on jobs" }
    }
} else { Dim "  no workflows found" }
if (-not (Get-ChildItem .github -Filter 'dependabot.y*ml' -ErrorAction SilentlyContinue)) { Dim "  no Dependabot configuration" }
if (-not ((Test-Path .github/CODEOWNERS) -or (Test-Path CODEOWNERS))) { Dim "  no CODEOWNERS" }
if (-not ((Test-Path SECURITY.md) -or (Test-Path .github/SECURITY.md))) { Dim "  no SECURITY.md" }
if (-not (Get-ChildItem -Filter 'LICENSE*' -ErrorAction SilentlyContinue) -and -not (Get-ChildItem -Filter 'COPYING*' -ErrorAction SilentlyContinue)) { Warn "!  no LICENSE (state your terms explicitly)" }

Write-Host ""
Write-Host "------------------------------------------" -ForegroundColor DarkGray
Dim "Not visible from here: rulesets, required checks, secret scanning, push protection,"
Dim "private vulnerability reporting, repository visibility. Check them on GitHub (gh api)."
if ($script:High -gt 0) { Write-Host "$($script:High) high-severity lead(s) - confirm; rotate before cleaning history." -ForegroundColor Red; exit 1 }
Ok "No high-severity leads."
exit 0
