# RemMap Homebrew Tap

Homebrew formulae for RemMap open-source command-line tools on macOS and Linux.

## Install

```bash
brew tap remmapai/tap
brew install remmapai/tap/remmap
```

Homebrew 7 and newer ask you to trust third-party taps before installing from them. If Homebrew reports that the tap is untrusted, trust it once and install again:

```bash
brew trust remmapai/tap
```

Or install a formula directly without tapping first:

```bash
brew install remmapai/tap/remmap
brew install remmapai/tap/remmap-threats
brew install remmapai/tap/remmap-mcp-conformance
brew install remmapai/tap/remmap-llms-lint
brew install remmapai/tap/remmap-xmcp-header-guard
brew install remmapai/tap/remmap-crosswalk
```

## Formulae

| Formula | Command | What it does | Source |
|---|---|---|---|
| [`remmap`](Formula/remmap.rb) | `remmap` | Unified AI, MCP, agentic, ML model, and Snowflake security CLI and MCP server, with SARIF 2.1.0 and OCSF 1.3.0 output. | [PyPI: remmap](https://pypi.org/project/remmap/) |
| [`remmap-check`](Formula/remmap-check.rb) | `remmap-check` | Audit, fix and verify AI-agent readiness for websites, APIs, MCP servers, A2A agents and repos. | [PyPI: remmap-check](https://pypi.org/project/remmap-check/) |
| [`remmap-threats`](Formula/remmap-threats.rb) | `remmap-threats` | Query the RemMap AI and MCP security threat feed (JSON, Atom, RSS, JSON Feed, STIX 2.1, OPML). | [PyPI: remmap-threats](https://pypi.org/project/remmap-threats/) |
| [`remmap-mcp-conformance`](Formula/remmap-mcp-conformance.rb) | `remmap-mcp-conformance` | Test MCP servers (Streamable HTTP and stdio) for protocol conformance, schema validity and security headers. | [GitHub: remmap-mcp-conformance](https://github.com/remmapai/remmap-mcp-conformance) |
| [`remmap-llms-lint`](Formula/remmap-llms-lint.rb) | `remmap-llms-lint` | Lint `llms.txt` and `llms-full.txt` files for structure, link health, token budgets and freshness. | [GitHub: remmap-llms-lint](https://github.com/remmapai/remmap-llms-lint) |
| [`remmap-xmcp-header-guard`](Formula/remmap-xmcp-header-guard.rb) | `remmap-xmcp-header-guard` | Audit MCP HTTP & gateway headers for X-Mesh-Mcp-Tool spoofing, Origin/DNS-rebinding, CORS, Host, and session hygiene. | [GitHub: remmap-xmcp-header-guard](https://github.com/remmapai/remmap-xmcp-header-guard) |
| [`remmap-crosswalk`](Formula/remmap-crosswalk.rb) | `remmap-crosswalk` | Audit cross-framework mappings between MITRE ATLAS, OWASP GenAI/Agentic/MCP, CSA MAESTRO and NIST AI RMF for stale identifiers; export JSON or STIX 2.1, or serve a read-only MCP server. | [GitHub: remmap-crosswalk](https://github.com/remmapai/remmap-crosswalk) |

Each formula installs a zero-dependency Python package into its own virtual environment. Homebrew provides the Python runtime.

## Upgrade and uninstall

```bash
brew update
brew upgrade remmap-check
brew uninstall remmap-check
brew untap remmapai/tap
```

## Other install options

- Python: `uvx remmap doctor`, `pip install remmap` ([PyPI](https://pypi.org/project/remmap/)), or `pip install remmap-check` ([PyPI](https://pypi.org/project/remmap-check/))
- Node.js: `npx @remmap/check` ([npm](https://www.npmjs.com/package/@remmap/check))

## Development

```bash
ruby -c Formula/*.rb
python3 scripts/verify_tarballs.py
brew style Formula/*.rb
```

Learn more at [remmap.com](https://remmap.com) and [remmap.com/tools](https://remmap.com/tools).

## License

MIT. See [LICENSE](LICENSE).
