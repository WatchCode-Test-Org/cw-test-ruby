# Planted findings: cw-test-ruby

66 findings were put in this repo on purpose. CodeWatch should report every one of them. Same data for scripts: `expected-findings.json`.

| Type | Planted |
|---|---|
| SAST | 8 |
| SCA | 4 |
| CBOM | 14 |
| AI-BOM | 13 |
| IaC | 16 |
| Secrets | 11 |

## SAST: flaws in the code

| # | CWE | Finding | Location |
|---|---|---|---|
| sast-01 | CWE-352 | CSRF protection disabled | `qa-fixtures/sast/vulnerable_controller.rb:3` |
| sast-02 | CWE-89 | SQL injection | `qa-fixtures/sast/vulnerable_controller.rb:6` |
| sast-03 | CWE-78 | OS command injection | `qa-fixtures/sast/vulnerable_controller.rb:10` |
| sast-04 | CWE-79 | Reflected XSS | `qa-fixtures/sast/vulnerable_controller.rb:14` |
| sast-05 | CWE-502 | Unsafe deserialization | `qa-fixtures/sast/vulnerable_controller.rb:18` |
| sast-06 | CWE-22 | Path traversal | `qa-fixtures/sast/vulnerable_controller.rb:22` |
| sast-07 | CWE-915 | Mass assignment | `qa-fixtures/sast/vulnerable_controller.rb:26` |
| sast-08 | CWE-601 | Open redirect | `qa-fixtures/sast/vulnerable_controller.rb:30` |

## SCA: vulnerable dependencies

| # | Package | CVE | Location |
|---|---|---|---|
| sca-01 | rack 2.0.7 | CVE-2019-16782 | `qa-fixtures/deps/Gemfile.lock` |
| sca-02 | nokogiri 1.10.3 | CVE-2019-5477 | `qa-fixtures/deps/Gemfile.lock` |
| sca-03 | loofah 2.2.2 | CVE-2018-16468 | `qa-fixtures/deps/Gemfile.lock` |
| sca-04 | actionpack 5.2.2 | CVE-2020-8164 | `qa-fixtures/deps/Gemfile.lock` |

## CBOM: cryptography in use

| # | Asset | Location |
|---|---|---|
| cbom-01 | AES-256-GCM | `qa-fixtures/crypto/crypto_use.rb:6` |
| cbom-02 | 3DES-CBC | `qa-fixtures/crypto/crypto_use.rb:10` |
| cbom-03 | AES-128-ECB | `qa-fixtures/crypto/crypto_use.rb:11` |
| cbom-04 | MD5 | `qa-fixtures/crypto/crypto_use.rb:12` |
| cbom-05 | SHA-1 | `qa-fixtures/crypto/crypto_use.rb:13` |
| cbom-06 | RSA-1024 | `qa-fixtures/crypto/crypto_use.rb:14` |
| cbom-07 | EC-P-256 | `qa-fixtures/crypto/crypto_use.rb:18` |
| cbom-08 | HMAC-SHA-256 | `qa-fixtures/crypto/crypto_use.rb:19` |
| cbom-09 | bcrypt | `qa-fixtures/crypto/crypto_use.rb:20` |
| cbom-10 | RSA-2048 certificate | `qa-fixtures/crypto/certs/server.crt` |
| cbom-11 | RSA-1024 certificate signed with SHA-1 | `qa-fixtures/crypto/certs/weak.crt` |
| cbom-12 | RSA-2048 private key | `qa-fixtures/crypto/certs/server.key` |
| cbom-13 | RSA-1024 private key | `qa-fixtures/crypto/certs/weak.key` |
| cbom-14 | EC-P-256 private key | `qa-fixtures/crypto/certs/ec.key` |

## AI-BOM: AI in use

| # | Kind | Asset | Location |
|---|---|---|---|
| aibom-01 | Model | gpt-4o-mini | `qa-fixtures/ai/ai_use.rb:11` |
| aibom-02 | Model | text-embedding-3-small | `qa-fixtures/ai/ai_use.rb:12` |
| aibom-03 | Model | claude-sonnet-4-5 | `qa-fixtures/ai/ai_use.rb:16` |
| aibom-04 | Model | llama3.1:8b | `qa-fixtures/ai/ai_use.rb:20` |
| aibom-05 | Model | tiny-qa.gguf | `qa-fixtures/ai/models/tiny-qa.gguf` |
| aibom-06 | AI service | Anthropic API | `qa-fixtures/ai/ai_use.rb:2` |
| aibom-07 | AI service | OpenAI API | `qa-fixtures/ai/ai_use.rb:4` |
| aibom-08 | AI service | Ollama | `qa-fixtures/ai/ai_use.rb:20` |
| aibom-09 | AI service | Mistral AI API | `qa-fixtures/ai/ai_use.rb:24` |
| aibom-10 | Library | anthropic 1.14.0 | `qa-fixtures/ai/ai_use.rb:2` |
| aibom-11 | Library | ruby-openai 8.3.0 | `qa-fixtures/ai/ai_use.rb:4` |
| aibom-12 | MCP server | @modelcontextprotocol/server-github | `qa-fixtures/ai/.mcp.json:3` |
| aibom-13 | MCP server | docs | `qa-fixtures/ai/.mcp.json:8` |

## IaC: misconfigurations

| # | CodeWatch rule | Finding | Location |
|---|---|---|---|
| iac-01 | CW-IAC-AWS-24 | SSH open to the internet | `qa-fixtures/iac/main.tf:2` |
| iac-02 | CW-IAC-AWS-20 | Public S3 bucket | `qa-fixtures/iac/main.tf:12` |
| iac-03 | CW-IAC-AWS-17 | Publicly accessible database | `qa-fixtures/iac/main.tf:21` |
| iac-04 | CW-IAC-AWS-16 | Unencrypted database | `qa-fixtures/iac/main.tf:21` |
| iac-05 | CW-IAC-AWS-3 | Unencrypted volume | `qa-fixtures/iac/main.tf:29` |
| iac-06 | CW-IAC-AWS-62 | IAM policy allows everything | `qa-fixtures/iac/main.tf:35` |
| iac-07 | CW-IAC-K8S-16 | Privileged container | `qa-fixtures/iac/deployment.yaml:2` |
| iac-08 | CW-IAC-K8S-17 | Shares the host PID namespace | `qa-fixtures/iac/deployment.yaml:2` |
| iac-09 | CW-IAC-K8S-19 | Shares the host network | `qa-fixtures/iac/deployment.yaml:2` |
| iac-10 | CW-IAC-K8S-20 | Privilege escalation allowed | `qa-fixtures/iac/deployment.yaml:2` |
| iac-11 | CW-IAC-K8S-23 | Container runs as root | `qa-fixtures/iac/deployment.yaml:2` |
| iac-12 | CW-IAC-K8S-14 | Image uses the latest tag | `qa-fixtures/iac/deployment.yaml:2` |
| iac-13 | CW-IAC-DOCKER-7 | Base image uses the latest tag | `qa-fixtures/iac/Dockerfile:2` |
| iac-14 | CW-IAC-DOCKER-4 | ADD instead of COPY | `qa-fixtures/iac/Dockerfile:3` |
| iac-15 | CW-IAC-DOCKER-1 | SSH port exposed | `qa-fixtures/iac/Dockerfile:4` |
| iac-16 | CW-IAC-DOCKER-3 | Image runs as root | `qa-fixtures/iac/Dockerfile:1` |

## Secrets (all fake)

| # | Finding | Where | Location |
|---|---|---|---|
| secrets-01 | AWS access key ID | Current files | `qa-fixtures/secrets/app.env:2` |
| secrets-02 | AWS secret access key | Current files | `qa-fixtures/secrets/app.env:3` |
| secrets-03 | GitHub token | Current files | `qa-fixtures/secrets/app.env:4` |
| secrets-04 | Stripe key | Current files | `qa-fixtures/secrets/app.env:5` |
| secrets-05 | Slack webhook | Current files | `qa-fixtures/secrets/settings.yaml:2` |
| secrets-06 | Generic API key | Current files | `qa-fixtures/secrets/settings.yaml:3` |
| secrets-07 | Database password in a connection URL | Current files | `qa-fixtures/secrets/settings.yaml:4` |
| secrets-08 | Private key file | Current files | `qa-fixtures/crypto/certs/server.key:1` |
| secrets-09 | Private key file | Current files | `qa-fixtures/crypto/certs/weak.key:1` |
| secrets-10 | Private key file | Current files | `qa-fixtures/crypto/certs/ec.key:1` |
| secrets-11 | GitLab token, deleted but still in Git history | Git history only | `qa-fixtures/secrets/old-deploy.env:1` |

## Must not be reported

Safe code next to the flaws. A finding here is a false positive.

- `qa-fixtures/sast/vulnerable_controller.rb:34`: Parameterized query (not CWE-89)
- `qa-fixtures/secrets/app.env:6`: Placeholder, not a secret
- `qa-fixtures/ai/ai_use.rb:6`: Model name in a comment (not AI)
- `qa-fixtures/ai/ai_use.rb:7`: A printer model, not an AI model (not AI)

## What else a scan shows

- One planted file can trigger more than one rule. The IaC files, for example, also trigger best-practice checks that are not listed here.
- A vulnerable package usually has more CVEs than the one listed.
- The rest of the code comes from https://github.com/OWASP/railsgoat and has its own flaws. They are not planted by us and not listed here.
