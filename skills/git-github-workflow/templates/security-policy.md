# SECURITY.md template

Copy to `SECURITY.md`. Replace `<...>` and delete what does not apply. Keep promises you
can actually keep.

```markdown
# Security Policy

## Supported versions

| Version | Supported |
|---|---|
| <latest major> | ✅ security fixes |
| < <latest major> | ❌ |

## Reporting a vulnerability

**Please do not open a public issue.**

Use GitHub's private reporting: **Security → Report a vulnerability** on this repository,
or email <security-contact-address> (a role address, not a personal one).

Please include: what the problem is and where (file/endpoint), how to reproduce it, what an
attacker could achieve, and a suggested fix if you have one. Do not include real personal
data.

| | |
|---|---|
| Acknowledgement | within <3> business days |
| Initial assessment | within <7> days |
| Fix for a confirmed high-severity issue | as fast as we can; we will keep you updated |
| Credit | in the release notes, unless you prefer otherwise |

We will not take legal action against anyone who reports in good faith, avoids privacy
violations and service disruption, and gives us reasonable time to fix before disclosure.

## Scope

In scope: <this repository's code, the deployed application at <url>, its API>.
Out of scope: <third-party services, social engineering, denial-of-service, physical
attacks, findings from automated scanners without a demonstrated impact>.

## How we handle secrets and data

<One paragraph: where secrets live (never in the repo), how they are rotated, whether any
personal data is processed, where to read the privacy policy.>
```

Also enable GitHub **private vulnerability reporting** (check availability for your
repository type and plan) so the "Report a vulnerability" button exists.
