#!/usr/bin/env bash
# Devleck Senior Engineer Skills — read-only project coverage baseline.
#
# Checks which baseline ARTEFACTS exist in a project, mapped to the rows of the
# coverage matrix (skills/project-lifecycle/references/coverage-matrix.md). It
# answers "is there a README, a licence, CI, tests, a lockfile, a security policy,
# robots.txt, migrations…?" so a phase gate starts from facts. It makes no network
# calls and modifies nothing.
#
# Presence is not quality: a test directory can hold one empty test. Everything it
# prints is a LEAD, not a finding. Rows it cannot check (UX, legal, backups drilled,
# restore tested…) remain for a human — the matrix still has to be completed.
#
# Usage:  ./coverage-scan.sh [path]
# Exit:   0 baseline present · 1 core baseline items missing · 2 usage error

set -uo pipefail
ROOT="${1:-.}"
cd "$ROOT" 2>/dev/null || { echo "coverage-scan: cannot enter '$ROOT'" >&2; exit 2; }

MISSING=0; FOUND=0; INFO=0
red() { printf '\033[31m%s\033[0m' "$*"; }
ylw() { printf '\033[33m%s\033[0m' "$*"; }
grn() { printf '\033[32m%s\033[0m' "$*"; }
dim() { printf '\033[2m%s\033[0m' "$*"; }
san() { LC_ALL=C tr -d '\000-\010\013-\037\177'; }   # strip terminal control characters from untrusted text
sec() { printf '\n\033[1m%s\033[0m\n\033[2m%s\033[0m\n' "$1" "────────────────────────────────────────────"; }

PRUNE=( \( -name node_modules -o -name .git -o -name vendor -o -name dist -o -name build -o -name .next -o -name target -o -name __pycache__ -o -name .venv -o -name venv -o -name coverage -o -name .claude -o -name .cursor -o -name .codex -o -name .gemini -o -name .agents \) -prune -o )

# fname <pattern>...  -> first file or directory whose name matches any pattern
fname() {
  local args=() first=1 p
  for p in "$@"; do [ "$first" -eq 0 ] && args+=(-o); args+=(-iname "$p"); first=0; done
  find . -maxdepth 5 "${PRUNE[@]}" \( "${args[@]}" \) -print 2>/dev/null | head -1
}
# gr <ERE>  -> first CODE/CONFIG file whose content matches (no prose: .md/.txt/.html excluded,
#              so documentation about a topic is not mistaken for an implementation)
# grx <ERE> -> same, but also searches html, md, txt and xml (for public-surface checks)
_gr() {
  local extra=(); [ "$#" -gt 1 ] && extra=("${@:2}")
  grep -rEil "$1" . \
    --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=vendor --exclude-dir=dist \
    --exclude-dir=build --exclude-dir=.next --exclude-dir=target --exclude-dir=.venv --exclude-dir=venv \
    --exclude-dir=.claude --exclude-dir=.cursor --exclude-dir=.codex --exclude-dir=.gemini --exclude-dir=.agents \
    --include='*.js' --include='*.ts' --include='*.tsx' --include='*.jsx' --include='*.mjs' --include='*.py' \
    --include='*.php' --include='*.rb' --include='*.go' --include='*.java' --include='*.cs' --include='*.rs' \
    --include='*.json' --include='*.toml' --include='*.yml' --include='*.yaml' ${extra[@]+"${extra[@]}"} 2>/dev/null | head -1
}
gr()  { _gr "$1"; }
grx() { _gr "$1" --include='*.html' --include='*.md' --include='*.txt' --include='*.xml' --include='*.mdx'; }
# gdep <ERE> -> first dependency manifest that names the package
gdep() {
  local f
  for f in package.json requirements.txt pyproject.toml composer.json go.mod Gemfile Cargo.toml pom.xml build.gradle; do
    [ -f "$f" ] && grep -Eiq "$1" "$f" 2>/dev/null && { echo "$f"; return; }
  done
}

# row <ID> <label> <evidence> <required:0|1>
row() {
  local id="$1" label="$2" ev="$3" req="${4:-0}"
  ev="$(printf '%s' "$ev" | san)"
  if [ -n "$ev" ]; then
    FOUND=$((FOUND+1)); printf '  %s %-4s %-44s %s\n' "$(grn ok)" "$id" "$label" "$(dim "$ev")"
  elif [ "$req" -eq 1 ]; then
    MISSING=$((MISSING+1)); printf '  %s %-4s %s\n' "$(red MISS)" "$id" "$label"
  else
    INFO=$((INFO+1)); printf '  %s %-4s %s\n' "$(ylw "  ? ")" "$id" "$label — not found (decide: done, N/A, or deferred)"
  fi
}

printf '\033[1m Devleck · Project Coverage Baseline \033[0m\n %s\n' "$(pwd)"
printf '%s\n' "$(dim ' Presence of artefacts, not quality. Leads, not findings.')"

IS_GIT=0; [ -d .git ] && command -v git >/dev/null 2>&1 && IS_GIT=1

sec "D1 · GIT & GITHUB"
row D1 "git repository"                 "$([ "$IS_GIT" -eq 1 ] && echo .git)" 1
row D1 ".gitignore"                     "$(fname .gitignore)" 1
if [ -f .gitignore ] && grep -qE '^\.env(\*|$|\.)|^\*\.env|^\.env' .gitignore 2>/dev/null; then row D1 ".gitignore covers .env" ".gitignore" 1; else row D1 ".gitignore covers .env" "" 1; fi
row D1 "LICENSE"                        "$(fname 'LICENSE*' 'COPYING*')" 1
row D1 "README"                         "$(fname 'README*')" 1
row D1 "SECURITY policy"                "$(fname 'SECURITY.md')"
row D1 "CHANGELOG"                      "$(fname 'CHANGELOG*')"
row D1 "CI workflow"                    "$(find . -maxdepth 4 \( -path './.github/workflows/*.yml' -o -path './.github/workflows/*.yaml' -o -name '.gitlab-ci.yml' -o -name 'azure-pipelines.yml' -o -path './.circleci/config.yml' -o -name 'Jenkinsfile' \) -print 2>/dev/null | head -1)" 1
row D1 "Dependabot / Renovate"          "$(fname 'dependabot.yml' 'dependabot.yaml' 'renovate.json' '.renovaterc*')"
row D1 "PR template"                    "$(fname 'pull_request_template*')"
row D1 "CODEOWNERS"                     "$(fname CODEOWNERS)"
row D1 ".gitattributes (line endings)"  "$(fname .gitattributes)"
row D1 "release tags"                   "$([ "$IS_GIT" -eq 1 ] && git tag 2>/dev/null | head -1)"
if [ "$IS_GIT" -eq 1 ]; then
  NX=$(git ls-files -s '*.sh' 2>/dev/null | awk '$1!="100755"{print $4}' | head -3 | tr '\n' ' ')
  [ -n "$NX" ] && printf '  %s %-4s shell scripts tracked without the executable bit: %s\n' "$(ylw '  ! ')" D1 "$NX"
  TS=$(git ls-files 2>/dev/null | grep -E '(^|/)(\.env($|\.)|.*\.pem$|.*\.key$|id_rsa)' | grep -viE 'example|sample|template' | head -3 | tr '\n' ' ')
  [ -n "$TS" ] && { MISSING=$((MISSING+1)); printf '  %s %-4s secret-shaped files TRACKED: %s\n' "$(red MISS)" T1 "$TS"; }
fi

sec "E7 · TESTING   T4 · SUPPLY CHAIN"
row E7 "tests present"                  "$(fname 'test' 'tests' '__tests__' 'spec' 'specs' 'e2e' '*.test.*' '*.spec.*' '*_test.go' 'test_*.py' '*_test.py' '*Test.java' '*Tests.cs')" 1
row E7 "E2E / browser test setup"       "$(fname 'playwright.config.*' 'cypress.config.*' 'cypress' 'wdio.conf.*')"
row T4 "dependency lockfile"            "$(fname package-lock.json yarn.lock pnpm-lock.yaml bun.lockb poetry.lock Pipfile.lock uv.lock composer.lock Gemfile.lock go.sum Cargo.lock packages.lock.json)" 1
row T1 ".env.example (config contract)" "$(fname '.env.example' '.env.sample' '.env.template' 'env.example')"
row T1 "security headers / CSP in code"  "$(gr 'content-security-policy|helmet\(|secure_headers|SecurityHeaders|csp')"

sec "E3–E5 · BACKEND, DATA, API"
row E4 "database migrations"            "$(fname migrations migrate alembic prisma drizzle flyway liquibase db/migrate)"
row E5 "API contract (OpenAPI / GraphQL)" "$(fname 'openapi*' 'swagger*' '*.graphql' 'schema.graphql' 'asyncapi*')"
row E3 "input validation library"       "$(gr 'zod|joi|yup|pydantic|class-validator|ajv|valibot|marshmallow|FormRequest|Symfony.Component.Validator')"
row E3 "background jobs / queue"        "$(gr 'bullmq|bull|celery|sidekiq|resque|laravel.queue|hangfire|agenda|pg-boss|sqs|rabbitmq')"

sec "D2–D6 · DELIVERY & OPERATIONS"
row D2 "container / deploy config"      "$(fname Dockerfile 'docker-compose*' 'railway.json' 'railway.toml' 'fly.toml' 'vercel.json' 'render.yaml' 'netlify.toml' 'Procfile' 'app.yaml' '*.tf' 'serverless.yml' 'cdk.json')"
row D4 "health endpoint"                "$(gr '/health|/healthz|/ready|/livez|/status')"
row D4 "error tracking / telemetry"     "$(gr 'sentry|opentelemetry|datadog|rollbar|bugsnag|honeycomb|newrelic|appinsights')"
row D4 "structured logging"             "$(gr 'pino|winston|structlog|loguru|slog|zap\.|serilog|monolog|log4j|logrus')"
row D5 "backup / restore documented"    "$(grx 'pg_dump|mysqldump|backup|restore drill|point-in-time|pitr')"
row D6 "rollback / runbook documented"  "$(fname 'runbook*' 'RUNBOOK*' 'rollback*')"

sec "S · DOCUMENTATION"
row S1 "docs/ directory"                "$(fname docs)"
row S1 "decision records (ADRs)"        "$(fname adr adrs decisions 'ADR-*' '0001-*')"
row S1 "project phases file"            "$(fname PHASES.md)"
row S1 "contributing guide"             "$(fname 'CONTRIBUTING*')"

sec "V · PUBLIC SURFACE (web projects)"
WEB=$(fname '*.html' 'next.config.*' 'astro.config.*' 'nuxt.config.*' 'vite.config.*' 'svelte.config.*' 'gatsby-config.*' '_config.yml' 'hugo.*' 'public' 'static')
if [ -n "$WEB" ]; then
  row V1 "robots.txt"                   "$(fname robots.txt)"
  row V1 "sitemap"                      "$(fname 'sitemap*')"
  row V1 "custom 404 page"              "$(fname '404.*' 'not-found.*' '+error.*' '_error.*')"
  row V1 "favicon / app icons"          "$(fname 'favicon*' 'apple-touch-icon*' 'manifest.json' 'site.webmanifest')"
  row V1 "social share metadata (og:)"  "$(grx 'og:title|og:image|openGraph')"
  row V1 "structured data (JSON-LD)"    "$(grx 'application/ld\+json|schema\.org')"
  AIPOL="$(f=$(fname robots.txt); [ -n "$f" ] && grep -Eil 'GPTBot|OAI-SearchBot|ClaudeBot|Claude-SearchBot|PerplexityBot|Google-Extended' "$f" 2>/dev/null)"
  row V2 "AI-crawler policy stated in robots.txt (a decision, not a must)" "$AIPOL"
  row V3 "about / contact / pricing pages" "$(fname 'about*' 'contact*' 'pricing*')"
  row T2 "privacy policy"               "$(fname 'privacy*' 'politica-de-privacidad*')"
  row T3 "terms of service"             "$(fname 'terms*' 'tos*' 'terminos*')"
  row T2 "cookie consent"               "$(grx 'cookie.?consent|cookiebot|onetrust|consent.?mode|cookieconsent')"
  row X4 "accessibility tooling in repo" "$(gr 'jest-axe|axe-core|pa11y|eslint-plugin-jsx-a11y|lighthouse|@axe-core')"
  row X5 "i18n library or locale files" "$(gr 'i18next|next-intl|react-intl|lingui|gettext|vue-i18n|formatjs')"
else
  printf '  %s\n' "$(dim 'no web front end detected — V1–V3 rows are likely N/A (confirm with the owner)')"
fi

sec "T5 · AI FEATURES"
AI=$(gdep 'openai|anthropic|langchain|llama.?index|ollama|google-generativeai|@google/genai|vertexai|mistral')
if [ -n "$AI" ]; then printf '  %s %s\n' "$(ylw ' ! ')" "model API usage detected ($AI) — load ai-security: keys scoped/capped, tools gated, untrusted text handled"; else printf '  %s\n' "$(dim 'no model API usage detected — T5 likely N/A')"; fi

printf '\n\033[2m%s\033[0m\n' "────────────────────────────────────────────"
printf '  present: %s   not found (decide): %s   core baseline MISSING: %s\n' "$FOUND" "$INFO" "$MISSING"
printf '%s\n' "$(dim '  Next: fill docs/project/PHASES.md — every matrix row ✅, ➖ with a reason, or ⏳ with owner and date.')"
printf '%s\n' "$(dim '  Not checkable here: UX quality, legal review, restore drills, accessibility with real assistive tech.')"
[ "$MISSING" -gt 0 ] && exit 1 || exit 0
