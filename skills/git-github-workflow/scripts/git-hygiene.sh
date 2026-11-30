#!/usr/bin/env bash
# Devleck Senior Engineer Skills — read-only Git repository health check.
#
# Looks at the local repository only: working-tree state, tracked secret-shaped files,
# large files in the tree and in history, executable bits on scripts, line-ending
# state, merged and stale branches, tags, commit-message habits, and GitHub Actions
# workflow hygiene (unpinned actions, missing permissions, pull_request_target).
# It makes no network calls and changes nothing. It never prints your e-mail address.
#
# Everything it reports is a LEAD, not a finding — confirm by reading the repository.
# Server-side settings (rulesets, secret scanning, required checks) cannot be seen from
# here: check them in GitHub Settings or with `gh api`.
#
# Usage:  ./git-hygiene.sh [path]
# Exit:   0 no high-severity leads · 1 high-severity leads · 2 not a git repository

set -uo pipefail
ROOT="${1:-.}"
cd "$ROOT" 2>/dev/null || { echo "git-hygiene: cannot enter '$ROOT'" >&2; exit 2; }
command -v git >/dev/null 2>&1 || { echo "git-hygiene: git not found" >&2; exit 2; }
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "git-hygiene: '$(pwd)' is not a git repository" >&2; exit 2; }
cd "$(git rev-parse --show-toplevel)" || exit 2

HIGH=0
red() { printf '\033[31m%s\033[0m\n' "$*"; }
ylw() { printf '\033[33m%s\033[0m\n' "$*"; }
grn() { printf '\033[32m%s\033[0m\n' "$*"; }
dim() { printf '\033[2m%s\033[0m\n' "$*"; }
san() { LC_ALL=C tr -d '\000-\010\013-\037\177'; }   # strip terminal control characters from untrusted text
sec() { printf '\n\033[1m%s\033[0m\n\033[2m%s\033[0m\n' "$1" "────────────────────────────────────────────"; }
hi()  { HIGH=$((HIGH+1)); red "P1 · $*"; }

printf '\033[1m Devleck · Git Hygiene \033[0m\n %s\n' "$(pwd)"
dim " Local checks only. Leads, not findings."

BRANCH="$(git symbolic-ref --short -q HEAD || echo '(detached)')"
DEFAULT="$(git symbolic-ref --short -q refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')"
[ -z "$DEFAULT" ] && { git show-ref --verify --quiet refs/heads/main && DEFAULT=main || { git show-ref --verify --quiet refs/heads/master && DEFAULT=master; }; }
[ -z "$DEFAULT" ] && DEFAULT="$BRANCH"

sec "1 · STATE"
echo "  branch: $BRANCH   default: $DEFAULT   remote: $(git remote 2>/dev/null | tr '\n' ' ')"
DIRTY=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
[ "$DIRTY" -gt 0 ] && ylw "!  $DIRTY uncommitted/untracked change(s) — commit, stash or discard deliberately" || grn "ok · working tree clean"
UP="$(git rev-parse --abbrev-ref '@{u}' 2>/dev/null || true)"
if [ -n "$UP" ]; then
  AB="$(git rev-list --left-right --count "HEAD...$UP" 2>/dev/null)"; A="${AB%%[[:space:]]*}"; B="${AB##*[[:space:]]}"
  [ "${A:-0}" -gt 0 ] && ylw "!  $A commit(s) ahead of $UP (not pushed)"
  [ "${B:-0}" -gt 0 ] && ylw "!  $B commit(s) behind $UP (fetch/pull)"
else
  [ "$BRANCH" != "(detached)" ] && dim "  no upstream configured for $BRANCH"
fi
git config user.name  >/dev/null 2>&1 || ylw "!  git user.name is not set"
git config user.email >/dev/null 2>&1 || ylw "!  git user.email is not set"
case "$DEFAULT" in main|master) : ;; *) dim "  default branch is '$DEFAULT' (main is the convention)";; esac

sec "2 · SECRET-SHAPED FILES"
TS="$(git ls-files | grep -E '(^|/)(\.env($|\.)|.*\.pem$|.*\.key$|.*\.p12$|.*\.pfx$|id_rsa|id_ed25519|.*service-account.*\.json)' | grep -viE 'example|sample|template' | head -5)"
if [ -n "$TS" ]; then hi "secret-shaped files are TRACKED (rotate first, then clean history):"; echo "$TS" | san | sed 's/^/     /'; else grn "ok · none tracked"; fi
HS="$(git log --all --pretty=format: --name-only --diff-filter=A 2>/dev/null | grep -E '(^|/)(\.env($|\.)|.*\.pem$|.*\.key$|id_rsa|id_ed25519)' | grep -viE 'example|sample|template' | sort -u | head -5)"
if [ -n "$HS" ]; then hi "secret-shaped files exist in HISTORY (present in every clone):"; echo "$HS" | san | sed 's/^/     /'; ylw "     Order: 1 rotate  2 check provider logs  3 purge history  4 enable scanning + push protection"; else grn "ok · none ever added"; fi
[ -f .gitignore ] || ylw "!  no .gitignore"
if [ -f .gitignore ] && ! grep -qE '^\.env' .gitignore 2>/dev/null; then ylw "!  .gitignore does not cover .env"; fi

sec "3 · LARGE FILES"
# Sizes come from git itself (no shell is started per file): file names are untrusted input,
# so they are never interpolated into shell code.
BIG="$(git ls-tree -r -l HEAD 2>/dev/null | awk -F'\t' '{ split($1, m, " "); if (m[4]+0 > 5242880) printf "%s\t%s\n", m[4], $2 }' | sort -rn | head -5)"
if [ -n "$BIG" ]; then ylw "!  tracked files over 5 MB (consider Git LFS or external storage):"; echo "$BIG" | san | awk -F'\t' '{printf "     %.1f MB  %s\n", $1/1048576, $2}'; else grn "ok · no tracked file over 5 MB"; fi
BH="$(git rev-list --objects --all 2>/dev/null | git cat-file --batch-check='%(objecttype) %(objectsize) %(rest)' 2>/dev/null | awk '$1=="blob" && $2>10485760 {printf "     %.1f MB  %s\n", $2/1048576, $3}' | sort -rn | head -5)"
[ -n "$BH" ] && { ylw "!  blobs over 10 MB in history (clone size):"; echo "$BH"; } || grn "ok · no history blob over 10 MB"

sec "4 · EXECUTABLE BITS AND LINE ENDINGS"
NX="$(git ls-files -s '*.sh' 2>/dev/null | awk '$1!="100755"{print $4}' | head -5)"
if [ -n "$NX" ]; then ylw "!  shell scripts tracked without the executable bit (CI on Linux will fail):"; echo "$NX" | san | sed 's/^/     /'; echo "     fix: git update-index --add --chmod=+x <file>"; else grn "ok · tracked .sh files are executable (or none)"; fi
[ -f .gitattributes ] && grn "ok · .gitattributes present" || ylw "!  no .gitattributes (line endings depend on each contributor's settings)"
CR="$(git ls-files --eol 2>/dev/null | awk '$1 ~ /crlf/ && $2 ~ /lf|crlf/ {n++} END{print n+0}')"
[ "$CR" -gt 0 ] && dim "  $CR file(s) with CRLF in the index/working tree (review with: git ls-files --eol)"

sec "5 · BRANCHES AND TAGS"
MERGED="$(git branch --merged "$DEFAULT" --format='%(refname:short)' 2>/dev/null | grep -vxE "$DEFAULT|$BRANCH|main|master|develop" | head -10)"
[ -n "$MERGED" ] && { ylw "!  local branches already merged into $DEFAULT (safe to delete):"; echo "$MERGED" | san | sed 's/^/     /'; } || grn "ok · no merged local branches lingering"
STALE="$(git for-each-ref --sort=committerdate refs/heads --format='%(committerdate:short) %(refname:short)' 2>/dev/null | awk -v d="$(date -d '90 days ago' +%F 2>/dev/null || date -v-90d +%F 2>/dev/null)" 'd!="" && $1<d {print "     "$0}' | head -5)"
[ -n "$STALE" ] && { ylw "!  local branches untouched for 90+ days:"; echo "$STALE"; }
TAG="$(git describe --tags --abbrev=0 2>/dev/null || true)"
if [ -n "$TAG" ]; then
  SINCE="$(git rev-list --count "$TAG..HEAD" 2>/dev/null)"
  echo "  latest tag: $TAG (+$SINCE commit(s) since)"
  git tag | grep -qvE '^v?[0-9]+\.[0-9]+\.[0-9]+' && dim "  some tags are not SemVer-shaped"
else
  dim "  no tags (releases should be annotated SemVer tags: git tag -a vX.Y.Z)"
fi

sec "6 · COMMIT HABITS (last 30)"
N="$(git rev-list --count HEAD 2>/dev/null || echo 0)"
if [ "$N" -gt 0 ]; then
  LOG="$(git log -30 --pretty=%s 2>/dev/null)"
  TOT="$(echo "$LOG" | wc -l | tr -d ' ')"
  LONG="$(echo "$LOG" | awk 'length($0)>72' | wc -l | tr -d ' ')"
  CONV="$(echo "$LOG" | grep -cE '^(feat|fix|docs|chore|refactor|test|perf|build|ci|style|revert)(\(.+\))?!?: ')"
  WIP="$(echo "$LOG" | grep -ciE '^(wip|update|fix|changes?|stuff|asdf|misc|\.+)$')"
  echo "  subjects: $TOT   conventional: $CONV   over 72 chars: $LONG   vague one-word: $WIP"
  [ "$WIP" -gt 2 ] && ylw "!  several vague commit subjects — say WHAT and WHY"
  MG="$(git log -30 --merges --pretty=%h 2>/dev/null | wc -l | tr -d ' ')"; echo "  merge commits in last 30: $MG"
else
  dim "  no commits yet"
fi

sec "7 · GITHUB ACTIONS HYGIENE (static read of workflow files)"
if ls .github/workflows/*.y*ml >/dev/null 2>&1; then
  for f in .github/workflows/*.y*ml; do
    grep -qE '^permissions:' "$f" || ylw "!  $f has no top-level 'permissions:' (token defaults may be broader than needed)"
    UNPIN="$(grep -E '^[[:space:]]*-?[[:space:]]*uses:[[:space:]]*[^./][^@]*@' "$f" | grep -vE '@[0-9a-f]{40}([[:space:]]|$)' | grep -vE 'uses:[[:space:]]*\./' | head -3)"
    [ -n "$UNPIN" ] && { ylw "!  $f: actions not pinned to a full commit SHA:"; echo "$UNPIN" | san | sed 's/^/     /'; }
    grep -qE 'pull_request_target' "$f" && ylw "!  $f uses pull_request_target — never check out/execute fork code with it"
    grep -nE '\$\{\{[[:space:]]*github\.(event\.(issue|pull_request|comment|head_commit)|head_ref)[^}]*\}\}' "$f" | grep -E 'run:|\|' >/dev/null 2>&1 && dim "  $f interpolates untrusted event data — pass it via env, not inside run:"
    grep -qE 'timeout-minutes' "$f" || dim "  $f: no timeout-minutes on jobs"
  done
else
  dim "  no workflows found"
fi
ls .github/dependabot.y*ml >/dev/null 2>&1 || dim "  no Dependabot configuration"
[ -f .github/CODEOWNERS ] || [ -f CODEOWNERS ] || dim "  no CODEOWNERS"
[ -f SECURITY.md ] || [ -f .github/SECURITY.md ] || dim "  no SECURITY.md"
[ -f LICENSE ] || ls LICENSE* COPYING* >/dev/null 2>&1 || ylw "!  no LICENSE (state your terms explicitly)"

printf '\n\033[2m%s\033[0m\n' "────────────────────────────────────────────"
dim "Not visible from here: rulesets, required checks, secret scanning, push protection,"
dim "private vulnerability reporting, repository visibility. Check them on GitHub (gh api)."
if [ "$HIGH" -gt 0 ]; then red "$HIGH high-severity lead(s) — confirm; rotate before cleaning history."; exit 1; fi
grn "No high-severity leads."
exit 0
