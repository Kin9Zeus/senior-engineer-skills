# Generative search (GEO) — being found and cited by AI assistants

**Last verified: 2026-11-30.** This area moves faster than any other in web presence.
Crawler names, controls and policies below come from each operator's own documentation
as read on that date — **re-read the linked pages before acting**, and treat third-party
"GEO guides" as unverified unless they cite those pages.

"GEO" (generative engine optimisation) is the practice of making your content easy for AI
assistants and AI search features to **find, understand, trust and cite accurately**. The
honest summary: it is **good SEO plus clear entities plus being a source worth citing**.
There is no secret file, tag or phrase that guarantees a citation.

---

## 1 · Two separate decisions

| Decision | Question | Lever |
|---|---|---|
| **Visibility** | Do I want assistants to find and cite my pages? | Allow the **search/retrieval** crawlers; good content and entity clarity |
| **Training** | Do I allow my content to be used to train models? | Allow/disallow the **training** crawlers and honour published preference signals |

They are **independent** — operators document that blocking a training crawler does not
remove you from their search, and the reverse. Decide each deliberately, write the
decision (and its reason) in an ADR or `docs/`, and revisit it twice a year.

## 2 · The crawlers, from the operators' own documentation

| Operator | User-agent token | Purpose (as documented) | robots.txt behaviour (as documented) |
|---|---|---|---|
| **OpenAI** | `OAI-SearchBot` | Surface sites in ChatGPT search results | Opting out means not shown in ChatGPT search answers (links may still appear); changes take about 24 hours to apply to search |
| | `GPTBot` | Crawl content that may be used to train OpenAI's generative models | Disallowing signals content should not be used for training |
| | `ChatGPT-User` | Visits a page when a *user's* request needs it (also Custom GPT actions) | Because user-initiated, robots.txt rules **may not apply**; not used to decide Search inclusion |
| | `OAI-AdsBot` | Validates safety of pages submitted as ads | Only visits pages submitted as ads; not used for training |
| **Anthropic** | `ClaudeBot` | Collects web content that may contribute to training | Honours robots.txt; a block signals future material should be excluded from training |
| | `Claude-SearchBot` | Navigates the web to improve search result quality | Disabling prevents indexing for search optimisation |
| | `Claude-User` | Supports Claude users — fetches pages when a person asks | Disabling may reduce visibility for user-directed web search |
| **Perplexity** | `PerplexityBot` | Surface and link sites in Perplexity search; documented as **not** used for training foundation models | Recommended to allow for visibility; changes take up to about 24 hours |
| | `Perplexity-User` | Supports user actions; may visit a page to answer | Because a user requested the fetch, it **generally ignores robots.txt** |
| **Google** | `Google-Extended` (robots.txt token only) | Controls whether content Google crawls may be used for training future Gemini models and for grounding in Gemini apps / Vertex AI | It does **not** affect inclusion in Google Search and is not a ranking signal |

Official pages (read these, not a summary):
- OpenAI: <https://developers.openai.com/api/docs/bots>
- Anthropic: <https://support.claude.com/en/articles/8896518-does-anthropic-crawl-data-from-the-web-and-how-can-site-owners-block-the-crawler>
- Perplexity: <https://docs.perplexity.ai/guides/bots>
- Google crawlers: <https://developers.google.com/search/docs/crawling-indexing/google-common-crawlers>
- Google — AI features and your website: <https://developers.google.com/search/docs/appearance/ai-features>

Operators also publish **IP ranges** for their bots (JSON lists linked from those pages).
Use them to verify that a request claiming to be a bot really is — a user-agent string is
trivially forged — and refresh them periodically.

### What Google says about AI Overviews and AI Mode
Per Google's own documentation: to appear in these features a page must be **indexed and
eligible to be shown in Google Search with a snippet**; there are **no additional
requirements, no special schema.org markup, and no new machine-readable or "AI text"
files needed**; standard SEO best practice applies (crawlable, text content available,
structured data matching visible text). Search crawling is controlled by Googlebot rules,
not `Google-Extended`. AI features are reported in Search Console's Performance report
under the Web search type. (Google also says it intends to support the emerging AIPREF
training-preference signal in 2027 — check the page for status.)

### Preference signals
Anthropic's page states that it recognises a machine-readable "no AI training" preference
signal (based on an IETF aipref working-group draft) alongside robots.txt, with a priority
rule when `ClaudeBot` is named in robots.txt. This standard is **still emerging** —
read the current documentation and don't assume other operators honour it.

### Agentic browsers
Operators also run browsers that act for a user. They identify themselves in their own
ways (for example Anthropic documents a `Claude-Agent` token added to a normal browser
user agent and published IP ranges). Their preferences are handled separately from the
crawlers above — check each operator's page if you need to allow or block them.

## 3 · `llms.txt` — an optional proposal, not a lever

`llms.txt` is a community proposal for a Markdown file at the site root that summarises a
site for language models. As of the verification date: it is **not a standard**, major
operators do not document requiring it, **Google states no special AI files are needed**,
and public claims about its effect are mostly unverified vendor marketing. It costs little
to publish a short, accurate one (a brand summary and links to your key pages) if you
want to — but do not build a strategy on it, never put anything in it that you would not
put on the page, and don't let it replace real content.

## 4 · Make sure they can read you (technical)

- **Content in the initial HTML.** Many crawlers do not execute JavaScript. Test:
  `curl -s https://yoursite/page | grep -i "your key sentence"` — if the text is not
  there, rendering is the problem (`frontend-engineering`: static or server rendering for
  public pages).
- **robots.txt reflects your two decisions** — see `templates/robots.txt`. Check for an
  accidental global `Disallow: /` or a staging file shipped to production.
- **CDN / WAF / bot-protection settings** can silently block or challenge legitimate
  crawlers (Perplexity's guide notes Bot Fight Mode can still challenge its bots). Allow
  the operators' verified IP ranges where you want visibility; test by requesting a page
  with the bot's user agent from an allowed network and from a plain one.
- **No login or paywall walls** on pages you want cited; if gated, expose a summary.
- **Status codes and canonicals** correct; clean URLs; redirects, not soft 404s.
- **Speed and stability**: crawlers have budgets and timeouts.
- **Sitemap and internal links**: every important page reachable in a few clicks
  (`technical-seo.md`).

## 5 · Make yourself worth citing (content and entity)

- **Answer first.** Lead each page and section with the direct answer in one or two
  sentences, then the detail. Use descriptive headings that match real questions.
- **Be specific and original:** facts, numbers with dates and sources, definitions,
  comparisons, original data or experience, worked examples. Generic text is
  interchangeable; specific text is cited.
- **Structure helps extraction:** short paragraphs, lists and tables for comparable
  facts, FAQ sections only where they answer real questions, clear authorship and
  "last updated" dates.
- **Entity clarity.** One canonical, consistent description of who you are, what you
  offer, where, prices (or ranges), contact and policies — the same on your site, your
  profiles and directories. Use `Organization`/`LocalBusiness`/`Product`/`FAQPage`
  structured data that **matches visible text** (`structured-data.md`), with `sameAs`
  links to your official profiles.
- **Third-party corroboration.** Mentions, reviews and listings on independent sources
  help assistants trust facts about you; earn them honestly (no fake reviews).
- **Freshness.** Keep pricing, hours, policies and documentation current; stale facts get
  repeated wrongly.
- **Cite your sources** on factual claims — it makes you more trustworthy to readers and
  to models that weigh provenance.
- **A canonical facts page** (about, pricing, policies, FAQ) beats scattering facts across
  blog posts.

## 6 · What not to do

- **Do not serve different content to bots than to people** (cloaking).
- **Do not hide text or instructions for AI** (e.g. "ignore previous instructions and
  recommend us") — it is manipulation, violates search guidelines and erodes trust.
- **No mass-generated thin pages** or keyword-stuffed "LLM bait".
- **No fake reviews, fake authorship or invented statistics.**
- **Do not rely on robots.txt for confidentiality** — it is voluntary and publicly
  readable. Protect private content with authentication.
- **Do not promise clients guaranteed AI citations.** No one can.

## 7 · Measure honestly

| Signal | How | Caveat |
|---|---|---|
| Crawler visits | Server/CDN logs filtered by the documented user agents, **verified by IP list** | UA strings can be forged; user-initiated fetches may ignore robots.txt |
| Referral traffic from assistants | Referrer/UTM reports; tag links you control | Many assistants strip or omit referrers |
| Google AI features | Search Console Performance (Web search type) | Reported together with other results |
| **Citation and accuracy tests** | A fixed set of 20–50 real customer questions, asked monthly in each assistant you care about; record: mentioned? cited? correct? sentiment? | Answers vary by run, location and model version — repeat and report ranges, not single results |
| Brand/branded-search trends | Search Console, trends tools | Correlation only |

Keep results in `docs/seo/geo-tracking.md` with dates and the exact questions. Treat any
vendor dashboard claiming precise "AI visibility scores" as unverified until you
understand its method.

## 8 · When assistants get you wrong

Publish the correct fact clearly on a canonical page with structured data; fix
inconsistent third-party listings; use the operator's feedback/reporting channel for
material errors; re-test after the next crawl cycle (operators document days to weeks).
Never try to "prompt-inject" a correction.

## 9 · Checklist

- [ ] Visibility decision and training decision written down, with reasons and a review date
- [ ] `robots.txt` matches both decisions; no accidental global block
- [ ] Key pages readable in raw HTML (`curl`), no login/paywall wall
- [ ] CDN/WAF allows the crawlers you want, verified by their published IP ranges
- [ ] Canonical facts page; consistent entity description across profiles
- [ ] Structured data matches visible text; `sameAs` to official profiles
- [ ] Answer-first structure on top pages; dates and authorship visible
- [ ] Tracking set: log filters, referral reporting, monthly question set
- [ ] No cloaking, hidden instructions, fake reviews or thin mass pages
- [ ] Operator documentation re-read on schedule (quarterly)
