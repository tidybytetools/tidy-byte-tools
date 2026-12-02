# Changelog

What changed in tidy-byte-tools, newest first.

## 0.1.3 - 2026-12-02

- Links now point to tidybytetools.com. The package is also listed in the MCP Registry as `com.tidybytetools/tidy-byte-tools`, under our own domain. No code changes.

## 0.1.2 - 2026-12-02

- MCP Registry listing: plainer description, an icon, and links to the hosted paid version ([Apify](https://apify.com/tidybytetools?ref=mcp-registry), [API.market](https://api.market/store/tidy-byte-tools/tidy-byte-tools-api)). No code changes.

## 0.1.1 - 2026-11-17

- First PyPI release. Every dependency now comes from PyPI (no GitHub installs). hash-lite is installed as `tidy-hash-lite`, its PyPI name.
- Shorter MCP Registry description.

## 0.1.0 - 2026-11-17

- First release.
- One install that pulls in the eight free lite tools: json-repair-lite, json-shaper-lite, base64-lite, hash-lite, md-chunk-lite, doc2md-lite, pdf-table-pull-lite, and link-check-lite.
- `tidy-byte-tools` (also `tbt`) runs each lite as a subcommand. `tidy-byte-tools mcp` starts one MCP server with all 15 tools.
- The three lites that are not on PyPI yet (json-repair-lite, base64-lite, hash-lite) are installed from their GitHub tags. The others come from PyPI.
- Needs Python 3.10 or newer.
