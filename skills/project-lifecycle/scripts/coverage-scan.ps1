# Devleck Senior Engineer Skills - read-only project coverage baseline.
#
# Checks which baseline ARTEFACTS exist in a project, mapped to the rows of the
# coverage matrix (skills/project-lifecycle/references/coverage-matrix.md). It
# answers "is there a README, a licence, CI, tests, a lockfile, a security policy,
# robots.txt, migrations...?" so a phase gate starts from facts. It makes no network
# calls and modifies nothing.
#
# Presence is not quality: a test directory can hold one empty test. Everything it
# prints is a LEAD, not a finding. Rows it cannot check (UX, legal, restore drills,
# accessibility with real assistive tech) remain for a human.
#
# Usage:  .\coverage-scan.ps1 [-Path .]
# Exit:   0 baseline present | 1 core baseline items missing | 2 usage error
#
# Requires PowerShell 5.1+.

param([string]$Path = '.')

$ErrorActionPreference = 'SilentlyContinue'
if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Host "coverage-scan: cannot enter '$Path'" -ForegroundColor Red
    exit 2
}
Set-Location -LiteralPath $Path

$script:Missing = 0; $script:Found = 0; $script:Info = 0
# Folders never searched: dependencies, build output, and the suite's OWN installation folders
# (a project that ran the installer with -Project has .claude\skills\... full of Markdown that would
# otherwise be mistaken for the project's own evidence).
$SkipDirs = @('node_modules', '.git', 'vendor', 'dist', 'build', '.next', 'target', '__pycache__', '.venv', 'venv', 'coverage', '.claude', '.cursor', '.codex', '.gemini', '.agents')

# Depth-limited walk that never DESCENDS into skipped folders (so node_modules is not traversed).
function Get-ProjectItems([string]$Root, [int]$MaxDepth) {
    $stack = New-Object System.Collections.Generic.Stack[object]
    $stack.Push(@($Root, 0))
    while ($stack.Count -gt 0) {
        $cur = $stack.Pop(); $dir = $cur[0]; $depth = $cur[1]
        foreach ($item in (Get-ChildItem -LiteralPath $dir -Force -ErrorAction SilentlyContinue)) {
            if ($item.PSIsContainer) {
                if ($SkipDirs -contains $item.Name) { continue }
                $item
                if ($depth -lt $MaxDepth) { $stack.Push(@($item.FullName, ($depth + 1))) }
            } else { $item }
        }
    }
}

# Index every file and directory once.
$all = @(Get-ProjectItems (Get-Location).Path 5)
$codeExt = '\.(js|ts|tsx|jsx|mjs|py|php|rb|go|java|cs|rs|json|toml|ya?ml)$'
$proseExt = '\.(html|md|txt|xml|mdx)$'
$codeFiles = $all | Where-Object { -not $_.PSIsContainer -and $_.Name -match $codeExt }
$proseFiles = $all | Where-Object { -not $_.PSIsContainer -and $_.Name -match $proseExt }

function Sec([string]$t) { Write-Host ""; Write-Host $t -ForegroundColor White; Write-Host "------------------------------------------" -ForegroundColor DarkGray }

# FName <wildcard>... -> first file or folder whose name matches any wildcard
function FName([string[]]$patterns) {
    foreach ($p in $patterns) {
        $hit = $all | Where-Object { $_.Name -like $p } | Select-Object -First 1
        if ($hit) { return (Resolve-Path -LiteralPath $hit.FullName -Relative) }
    }
    return ''
}
# Gr <regex> -> first CODE/CONFIG file whose content matches. GrX also searches html/md/txt/xml.
function Gr([string]$re)  { $h = $codeFiles | Select-String -Pattern $re -List | Select-Object -First 1; if ($h) { return (Resolve-Path -LiteralPath $h.Path -Relative) }; return '' }
function GrX([string]$re) { $h = @($codeFiles) + @($proseFiles) | Select-String -Pattern $re -List | Select-Object -First 1; if ($h) { return (Resolve-Path -LiteralPath $h.Path -Relative) }; return '' }
# GDep <regex> -> first dependency manifest naming the package
function GDep([string]$re) {
    foreach ($f in 'package.json', 'requirements.txt', 'pyproject.toml', 'composer.json', 'go.mod', 'Gemfile', 'Cargo.toml', 'pom.xml', 'build.gradle') {
        if ((Test-Path $f) -and (Select-String -Path $f -Pattern $re -Quiet)) { return $f }
    }
    return ''
}

function Row([string]$id, [string]$label, [string]$ev, [int]$req = 0) {
    $ev = $ev -replace '[\x00-\x08\x0B-\x1F\x7F]', ''   # file names are untrusted: no terminal control characters
    if ($ev) { $script:Found++; Write-Host ("  ok   {0,-4} {1,-44} " -f $id, $label) -NoNewline -ForegroundColor Green; Write-Host $ev -ForegroundColor DarkGray }
    elseif ($req -eq 1) { $script:Missing++; Write-Host ("  MISS {0,-4} {1}" -f $id, $label) -ForegroundColor Red }
    else { $script:Info++; Write-Host ("  ?    {0,-4} {1} - not found (decide: done, N/A, or deferred)" -f $id, $label) -ForegroundColor Yellow }
}

Write-Host ""
Write-Host " Devleck - Project Coverage Baseline" -ForegroundColor White
Write-Host " $((Get-Location).Path)"
Write-Host " Presence of artefacts, not quality. Leads, not findings." -ForegroundColor DarkGray

$isGit = (Test-Path .git) -and [bool](Get-Command git -ErrorAction SilentlyContinue)

Sec "D1 - GIT & GITHUB"
Row D1 'git repository' $(if ($isGit) { '.git' } else { '' }) 1
Row D1 '.gitignore' (FName '.gitignore') 1
$envIgnored = ''
if (Test-Path .gitignore) { if (Select-String -Path .gitignore -Pattern '^\.env|^\*\.env' -Quiet) { $envIgnored = '.gitignore' } }
Row D1 '.gitignore covers .env' $envIgnored 1
Row D1 'LICENSE' (FName 'LICENSE*', 'COPYING*') 1
Row D1 'README' (FName 'README*') 1
Row D1 'SECURITY policy' (FName 'SECURITY.md')
Row D1 'CHANGELOG' (FName 'CHANGELOG*')
$ci = ''
if ((Get-ChildItem .github/workflows -Filter *.y*ml -ErrorAction SilentlyContinue | Select-Object -First 1) -or (Test-Path .gitlab-ci.yml) -or (Test-Path azure-pipelines.yml) -or (Test-Path .circleci/config.yml) -or (Test-Path Jenkinsfile)) { $ci = 'CI configuration' }
Row D1 'CI workflow' $ci 1
Row D1 'Dependabot / Renovate' (FName 'dependabot.y*ml', 'renovate.json', '.renovaterc*')
Row D1 'PR template' (FName 'pull_request_template*')
Row D1 'CODEOWNERS' (FName 'CODEOWNERS')
Row D1 '.gitattributes (line endings)' (FName '.gitattributes')
$tag = ''; if ($isGit) { $tag = (git tag 2>$null | Select-Object -First 1) }
Row D1 'release tags' $tag
if ($isGit) {
    $nx = git ls-files -s '*.sh' 2>$null | Where-Object { $_ -notmatch '^100755' } | ForEach-Object { ($_ -split "`t")[1] } | Select-Object -First 3
    if ($nx) { Write-Host ("  !    D1   shell scripts tracked without the executable bit: " + ($nx -join ' ')) -ForegroundColor Yellow }
    $ts = git ls-files 2>$null | Where-Object { $_ -match '(^|/)(\.env($|\.)|.*\.pem$|.*\.key$|id_rsa)' -and $_ -notmatch 'example|sample|template' } | Select-Object -First 3
    if ($ts) { $script:Missing++; Write-Host ("  MISS T1   secret-shaped files TRACKED: " + ($ts -join ' ')) -ForegroundColor Red }
}

Sec "E7 - TESTING   T4 - SUPPLY CHAIN"
Row E7 'tests present' (FName 'test', 'tests', '__tests__', 'spec', 'specs', 'e2e', '*.test.*', '*.spec.*', '*_test.go', 'test_*.py', '*_test.py', '*Test.java', '*Tests.cs') 1
Row E7 'E2E / browser test setup' (FName 'playwright.config.*', 'cypress.config.*', 'cypress', 'wdio.conf.*')
Row T4 'dependency lockfile' (FName 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'poetry.lock', 'Pipfile.lock', 'uv.lock', 'composer.lock', 'Gemfile.lock', 'go.sum', 'Cargo.lock', 'packages.lock.json') 1
Row T1 '.env.example (config contract)' (FName '.env.example', '.env.sample', '.env.template', 'env.example')
Row T1 'security headers / CSP in code' (Gr 'content-security-policy|helmet\(|secure_headers|SecurityHeaders|csp')

Sec "E3-E5 - BACKEND, DATA, API"
Row E4 'database migrations' (FName 'migrations', 'migrate', 'alembic', 'prisma', 'drizzle', 'flyway', 'liquibase')
Row E5 'API contract (OpenAPI / GraphQL)' (FName 'openapi*', 'swagger*', '*.graphql', 'schema.graphql', 'asyncapi*')
Row E3 'input validation library' (Gr 'zod|joi|yup|pydantic|class-validator|ajv|valibot|marshmallow|FormRequest|Symfony.Component.Validator')
Row E3 'background jobs / queue' (Gr 'bullmq|bull|celery|sidekiq|resque|laravel.queue|hangfire|agenda|pg-boss|sqs|rabbitmq')

Sec "D2-D6 - DELIVERY & OPERATIONS"
Row D2 'container / deploy config' (FName 'Dockerfile', 'docker-compose*', 'railway.json', 'railway.toml', 'fly.toml', 'vercel.json', 'render.yaml', 'netlify.toml', 'Procfile', 'app.yaml', '*.tf', 'serverless.yml', 'cdk.json')
Row D4 'health endpoint' (Gr '/health|/healthz|/ready|/livez|/status')
Row D4 'error tracking / telemetry' (Gr 'sentry|opentelemetry|datadog|rollbar|bugsnag|honeycomb|newrelic|appinsights')
Row D4 'structured logging' (Gr 'pino|winston|structlog|loguru|slog|serilog|monolog|log4j|logrus')
Row D5 'backup / restore documented' (GrX 'pg_dump|mysqldump|backup|restore drill|point-in-time|pitr')
Row D6 'rollback / runbook documented' (FName 'runbook*', 'RUNBOOK*', 'rollback*')

Sec "S - DOCUMENTATION"
Row S1 'docs/ directory' (FName 'docs')
Row S1 'decision records (ADRs)' (FName 'adr', 'adrs', 'decisions', 'ADR-*', '0001-*')
Row S1 'project phases file' (FName 'PHASES.md')
Row S1 'contributing guide' (FName 'CONTRIBUTING*')

Sec "V - PUBLIC SURFACE (web projects)"
$web = FName '*.html', 'next.config.*', 'astro.config.*', 'nuxt.config.*', 'vite.config.*', 'svelte.config.*', 'gatsby-config.*', '_config.yml', 'hugo.*', 'public', 'static'
if ($web) {
    Row V1 'robots.txt' (FName 'robots.txt')
    Row V1 'sitemap' (FName 'sitemap*')
    Row V1 'custom 404 page' (FName '404.*', 'not-found.*', '+error.*', '_error.*')
    Row V1 'favicon / app icons' (FName 'favicon*', 'apple-touch-icon*', 'manifest.json', 'site.webmanifest')
    Row V1 'social share metadata (og:)' (GrX 'og:title|og:image|openGraph')
    Row V1 'structured data (JSON-LD)' (GrX 'application/ld\+json|schema\.org')
    $aipol = ''
    $rb = FName 'robots.txt'
    if ($rb -and (Select-String -Path $rb -Pattern 'GPTBot|OAI-SearchBot|ClaudeBot|Claude-SearchBot|PerplexityBot|Google-Extended' -Quiet)) { $aipol = $rb }
    Row V2 'AI-crawler policy stated in robots.txt (a decision, not a must)' $aipol
    Row V3 'about / contact / pricing pages' (FName 'about*', 'contact*', 'pricing*')
    Row T2 'privacy policy' (FName 'privacy*', 'politica-de-privacidad*')
    Row T3 'terms of service' (FName 'terms*', 'tos*', 'terminos*')
    Row T2 'cookie consent' (GrX 'cookie.?consent|cookiebot|onetrust|consent.?mode|cookieconsent')
    Row X4 'accessibility tooling in repo' (Gr 'jest-axe|axe-core|pa11y|eslint-plugin-jsx-a11y|lighthouse|@axe-core')
    Row X5 'i18n library or locale files' (Gr 'i18next|next-intl|react-intl|lingui|gettext|vue-i18n|formatjs')
} else {
    Write-Host "  no web front end detected - V1-V3 rows are likely N/A (confirm with the owner)" -ForegroundColor DarkGray
}

Sec "T5 - AI FEATURES"
$ai = GDep 'openai|anthropic|langchain|llama.?index|ollama|google-generativeai|@google/genai|vertexai|mistral'
if ($ai) { Write-Host "   !   model API usage detected ($ai) - load ai-security: keys scoped/capped, tools gated, untrusted text handled" -ForegroundColor Yellow }
else { Write-Host "  no model API usage detected - T5 likely N/A" -ForegroundColor DarkGray }

Write-Host ""
Write-Host "------------------------------------------" -ForegroundColor DarkGray
Write-Host ("  present: {0}   not found (decide): {1}   core baseline MISSING: {2}" -f $script:Found, $script:Info, $script:Missing)
Write-Host "  Next: fill docs/project/PHASES.md - every matrix row done, N/A with a reason, or deferred with owner and date." -ForegroundColor DarkGray
Write-Host "  Not checkable here: UX quality, legal review, restore drills, accessibility with real assistive tech." -ForegroundColor DarkGray
if ($script:Missing -gt 0) { exit 1 } else { exit 0 }
