# Diamond Exch API MCP server

Lets Claude, Cursor and other [MCP](https://modelcontextprotocol.io) clients work with the Diamond Exch API: search the API reference and guides, look up any endpoint, and read live odds and results.

Diamond Exch API is an independent API provider, not run by or affiliated with Diamond Exchange or Betfair.

- Website: https://diamondexchapi.live
- API reference: https://docs.diamondexchapi.live/
- Code examples: https://github.com/fancy-diamond/diamondexchapi-api-examples
- Official SDKs for Node.js and Python: `npm install diamondexchapi` / `pip install diamondexchapi` (https://github.com/fancy-diamond/diamondexchapi-sdk)

## What an agent can do with it

| Tool | What it does | Needs a key |
| --- | --- | --- |
| `search_docs` | Search the API reference and the guides | No |
| `list_endpoints` | List every endpoint with a one-line summary | No |
| `get_endpoint` | One endpoint in full: parameters, response schema, errors, a curl example | No |
| `read_page` | Read a page of the site or reference as plain text | No |
| `get_account` | The client behind the key, its sports and limits | Yes |
| `list_sports`, `list_competitions`, `list_events` | What is on now and next | Yes |
| `get_event` | One match with every market: match odds, bookmaker, fancy and session lines | Yes |
| `get_odds` | Markets and prices for up to 50 events | Yes |
| `get_changes` | What changed since a token, for clients that poll | Yes |
| `list_results`, `get_market_result`, `get_event_results` | How markets ended | Yes |

Every tool is read-only. Nothing here can change an account.

## Try it before you install

[![Diamond Exch API MCP server](https://glama.ai/mcp/servers/fancy-diamond/diamondexchapi-mcp/badges/score.svg)](https://glama.ai/mcp/servers/fancy-diamond/diamondexchapi-mcp)

The [Glama listing](https://glama.ai/mcp/servers/fancy-diamond/diamondexchapi-mcp) shows every tool and the server's quality score. You can also call the hosted server from your browser with the [MCP Inspector](https://glama.ai/mcp/inspector): give it `https://mcp.diamondexchapi.live/mcp`.

## Two ways to connect

### 1. Hosted: nothing to install

```
https://mcp.diamondexchapi.live/mcp
```

The documentation tools work for anyone. The data tools use a shared sandbox demo key, so you can see real responses before you have a key of your own: prices are real time, the rate limit is low, and results are shown as `•••`.

Claude Code:

```
claude mcp add --transport http diamondexchapi https://mcp.diamondexchapi.live/mcp
```

Cursor, in `.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "diamondexchapi": { "url": "https://mcp.diamondexchapi.live/mcp" }
  }
}
```

### 2. Local: your own key

Run the server on your own machine with your key. The API accepts a key only from the server addresses you gave Diamond Exch API, so calls have to leave from your side; that is why your own key does not work through the hosted copy.

Claude Code:

```
claude mcp add diamondexchapi --env DIAMONDEXCHAPI_KEY=fg_test_… -- npx -y diamondexchapi-mcp
```

Cursor, Claude Desktop and other clients that take a JSON config:

```json
{
  "mcpServers": {
    "diamondexchapi": {
      "command": "npx",
      "args": ["-y", "diamondexchapi-mcp"],
      "env": { "DIAMONDEXCHAPI_KEY": "fg_test_…" }
    }
  }
}
```

| Variable | Meaning |
| --- | --- |
| `DIAMONDEXCHAPI_KEY` | Your key. `fg_test_…` calls the sandbox, `fg_live_…` the live API. Without it only the documentation tools work. |
| `DIAMONDEXCHAPI_BASE_URL` | Optional. A base URL, if it is not the one the key's prefix implies. |

Ask for a sandbox key at https://diamondexchapi.live/#contact.

Needs Node 20 or later.

## Good to know

- **These tools give snapshots.** They are for exploring, testing and building. A production integration should hold one Server-Sent Events stream (`GET /v1/stream`) and not poll; the reference and the [examples](https://docs.diamondexchapi.live/) show how.
- **The sandbox** allows 2 requests a second, one stream and 5 events per stream. Prices and results are real time.
- **A `403`** usually means the key is on the wrong base URL, or the request did not come from an address on your allowlist.
- **Keep the key out of** browsers, mobile apps, repositories and logs.

## Running the hosted copy yourself

```
DEMO_KEY=fg_test_… PUBLIC_HOSTS=localhost npm run start:http
```

It listens on `PORT` (8080 if not set) and serves `POST /mcp`.

## License

MIT. See [LICENSE](LICENSE).
