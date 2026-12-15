# CodeWatch test repo: Ruby

**Deliberately vulnerable. Never deploy it or copy code from it.** All keys, certificates and credentials are fake.

Based on [OWASP/railsgoat](https://github.com/OWASP/railsgoat) at commit `f5951f13089d85c979de09e7da3c8c0fb982f94a`, license MIT (the upstream license files are kept).
Changes made on 2026-12-15: CI configuration removed; `qa-fixtures/`, `expected-findings.json` and this file added.

`expected-findings.json` lists what the planted fixtures must produce for SAST, SCA, CBOM, AI-BOM, IaC and Secrets.
