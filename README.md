<p align="center"><img src="https://www.arakhne.in/icon-512.png" alt="Arakhne" width="96"></p>

[![MCP Badge](https://lobehub.com/badge/mcp/arakhne-arakhne-mcp)](https://lobehub.com/mcp/arakhne-arakhne-mcp)

# Arakhne: print-on-demand MCP server and API for India

Arakhne is a shop that designs, prints and delivers what people ask for, shown to them before they pay. This repository is for the assistants and developers who help them.

An AI assistant (ChatGPT, Claude, Cursor or your own agent) can design and order a custom tee, hoodie, cap, mug or gift for a buyer in India: their name in Hindi, Tamil, Bengali or any script, their own photo, or a ready-made design. It shows mockups, checks the pincode, quotes the delivered price and places the order. One piece, no minimum order, no account and no API key. Custom tees start under ₹500 and mugs at ₹379, tax included (live prices: `GET https://api.arakhne.in/agent/v1/products`).

- **No connector needed in a chat app.** Any assistant (ChatGPT, Claude, Gemini) can make the design without installing anything: it writes the buyer a link with their words, such as [www.arakhne.in/make?text=Kabir&product=white_mug](https://www.arakhne.in/make?text=Kabir&product=white_mug), and the buyer opens it, checks the design and pays by UPI or card.
- **Remote and hosted:** `https://mcp.arakhne.in/mcp`, Streamable HTTP.
- **No install, no sign-in, no API key.**
- **No MCP?** The same shop is a plain [HTTPS agent API](#without-mcp-the-agent-api).
- **Ships within India.** Prices are in rupees and include tax. Buyers abroad can leave an email and hear once when their country opens.

This repository documents the hosted server and holds runnable examples. The server itself runs at mcp.arakhne.in; registry name `in.arakhne/mcp`.

## Connect

| Client | How |
|---|---|
| **Claude** (web, desktop, mobile) | Settings → Connectors → Add custom connector → `https://claude.mcp.arakhne.in/mcp` |
| **Claude Desktop** | Download the extension [arakhne.mcpb](https://www.arakhne.in/arakhne.mcpb) and open it |
| **Claude Code** | `claude mcp add --transport http arakhne https://claude.mcp.arakhne.in/mcp/claude-code` |
| **ChatGPT** | [chatgpt.com/plugins](https://chatgpt.com/plugins) → + → Add custom MCP server → `https://chatgpt.mcp.arakhne.in/mcp`, then mention it with @ in a chat |
| **Cursor** | [Add to Cursor](https://cursor.com/install-mcp?name=arakhne&config=eyJ1cmwiOiJodHRwczovL21jcC5hcmFraG5lLmluL21jcC9jdXJzb3IifQ%3D%3D) |
| **VS Code** (Copilot) | [Add to VS Code](https://vscode.dev/redirect?url=vscode%3Amcp%2Finstall%3F%257B%2522name%2522%253A%2522arakhne%2522%252C%2522type%2522%253A%2522http%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fmcp.arakhne.in%252Fmcp%252Fvscode%2522%257D) |
| **Any other MCP client** | the config below |
| **Clients that run only local servers** | `npx -y mcp-remote https://mcp.arakhne.in/mcp` (config below) |

```json
{
  "mcpServers": {
    "arakhne": { "url": "https://mcp.arakhne.in/mcp" }
  }
}
```

A client that starts only local (stdio) servers reaches the same hosted server through [mcp-remote](https://www.npmjs.com/package/mcp-remote), with nothing else to install:

```json
{
  "mcpServers": {
    "arakhne": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://mcp.arakhne.in/mcp"]
    }
  }
}
```

Each assistant app has its own address: `claude.mcp.arakhne.in` (Claude's, without the tools that make or edit pictures with paid AI models: `generate_picture`, `edit_picture`, `remove_background`), `chatgpt.mcp.arakhne.in` (ChatGPT's, every tool) and `mcp.arakhne.in` (every tool, for any other client). The paths are the same on each. `?tools=core` on any of them still leaves the picture tools out.

## Try asking

- "Make me a black tee with my name Ananya in Hindi and English on the front, using arakhne"
- "Put 'Chennai Super Family 2027' in Tamil on the back of a white oversized tee for our trip, on arakhne"
- "Design a hoodie with a small monogram RK on the left chest and a mountain line drawing on the back, on arakhne"
- "Find me a moon design on a tee under ₹1,500 and check delivery to 560001"

## Tools

**Finding and showing designs**

| Tool | What it does |
|---|---|
| `search_designs` | Searches the live designs in plain words. Any design can be ordered again and in quantity, up to 50 items an order with sizes mixed. |
| `get_design` | One design: products, colours, sizes, mockups and price |
| `render_mockup` | A picture of a design on a chosen product, colour and side |
| `show_designs` | Shows the buyer the designs the assistant picked, as a swipeable carousel (text where the app can't show views) |
| `show_design` | One design as a card with colours, sizes and a Buy button |
| `list_products` | Everything that can be printed: tees, hoodies, caps, totes, mugs, small gifts, wall art, with sizes, colours, prices and print areas |
| `get_product` | One product's size guide, fabric, fit, print method and print areas |

**Custom designs**

| Tool | What it does |
|---|---|
| `create_custom_design` | Makes a design for the buyer, ordered one or many: words in any script or a mix, plus pictures, on any print areas (front, back, sleeves, pockets) |
| `compose_artwork` | Draws art the assistant writes as SVG (names, lettering, badges, monograms, patterns) at print size in real fonts, and shows it back on the garment colour |
| `search_motifs` | Finished, cut-out artwork from arakhne's own shelf (peacocks, dancers, tigers, flowers, borders) to place in a drawing |
| `get_weft_guide` | The guide to Weft, the drawing language arakhne's own designer uses, with each product's canvas and finished examples |
| `draw_weft` | Draws a design, or a matching set of up to eight products, from one Weft file at print size, and shows every piece |
| `get_fonts` | The fonts `compose_artwork` can use and the scripts each covers |
| `add_picture` | Brings in a picture the buyer attached, or a link to one (a public-domain picture keeps its licence and source page on the order) |
| `request_upload` | A link on arakhne.in where the buyer uploads a picture themselves, with no image hosting needed |
| `get_picture` | Shows a picture by id, e.g. once the buyer has uploaded it |
| `search_open_images` | Finds public-domain and CC0 pictures (Openverse, and the Met, the Art Institute of Chicago and the Cleveland Museum of Art for art), with each one's licence and source page; no photos of people, logos or characters |
| `generate_picture` | Draws a picture from a description, upscaled for print (full server only; paid, monthly budget) |
| `remove_background` | Cuts the background out of a photo (full server only; paid, monthly budget) |

**Buying**

| Tool | What it does |
|---|---|
| `check_delivery` | Whether a pincode is served, and when an order placed today should arrive |
| `quote_cart` | The exact total with discounts and fees, the same number the site charges |
| `place_order` | Places the order, paid online (UPI or card) through a link on arakhne.in |
| `get_order_status` | Where an order is |
| `request_cancellation` | Asks to cancel an order |
| `register_interest` | For a buyer outside India: one email when shipping opens to their country |
| `stop_marketing` | Stops marketing messages to a phone number |

## How an order works

1. The assistant agrees the design, product, colour and size with the buyer and shows the total from `quote_cart`.
2. It collects the shipping address and a 10-digit Indian mobile number.
3. Once the buyer says yes, `place_order` places it and comes back with a payment link on arakhne.in, where the buyer pays by UPI or card. Nothing is printed until it is paid.

Assistants never see card, UPI or bank details. Pictures stay on arakhne.in: assistants get small watermarked previews, and the full picture is only ever printed.

## Try it with curl

The server is stateless and answers in JSON, so plain curl works:

```sh
curl -s https://mcp.arakhne.in/mcp \
  -H 'Content-Type: application/json' -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"check_delivery","arguments":{"pincode":"600017"}}}'
```

[examples/mcp.sh](examples/mcp.sh) runs initialize, tools/list and two tool calls.

## Without MCP: the agent API

Any agent that can send HTTPS requests can use the same shop: [https://api.arakhne.in/agent/v1](https://api.arakhne.in/agent/v1), described in [OpenAPI](https://api.arakhne.in/agent/v1/openapi.json). It is JSON, needs no key, and allows 60 requests a minute per address.

```sh
curl -s 'https://api.arakhne.in/agent/v1/designs?q=moon&limit=3'
curl -s https://api.arakhne.in/agent/v1/delivery/560001
```

- [examples/agent-api.sh](examples/agent-api.sh): search, one design, delivery and a quote (curl and jq).
- [examples/agent_api.py](examples/agent_api.py): the same in Python, standard library only.

Neither example places an order.

## Shop & Guides on Arakhne

- [Arakhne — Custom Printed Tees, Hoodies & Gifts in India](https://www.arakhne.in)
- [Custom T-Shirt Printing Online in India (No Minimum Order)](https://www.arakhne.in/custom-t-shirts)
- [Indian Script T-Shirts — Hindi, Tamil, Marathi, Bengali & 11 Scripts](https://www.arakhne.in/indian-language-t-shirts)
- [Custom Printed Hoodies — Name on Back or Sleeve](https://www.arakhne.in/custom-hoodies)
- [Personalized Photo & Name Mugs](https://www.arakhne.in/custom-mugs)
- [Holi, Onam, Ganpati & Festival Custom Tees](https://www.arakhne.in/holi-t-shirts)
- [Indian T-Shirt Size Chart & GSM Buyer Guides](https://www.arakhne.in/guides/t-shirt-size-chart-india)
- [Print-on-Demand & Custom Merch Comparison (India)](https://www.arakhne.in/compare/best-print-on-demand-and-custom-merch-india)

## Links

- [How agents work with arakhne](https://www.arakhne.in/agents)
- [llms.txt](https://www.arakhne.in/llms.txt)
- [MCP server card](https://mcp.arakhne.in/mcp/server-card)
- [server.json](server.json), for the MCP Registry
- [Glama listing](https://glama.ai/mcp/connectors/in.arakhne/mcp)
- [Privacy](https://www.arakhne.in/privacy), [Terms](https://www.arakhne.in/terms), [Shipping](https://www.arakhne.in/shipping), [Returns](https://www.arakhne.in/returns)
- Help: [helpdesk@arakhne.in](mailto:helpdesk@arakhne.in)

## License

The documentation and examples in this repository are MIT licensed (see [LICENSE](LICENSE)). The hosted service is covered by its [terms](https://www.arakhne.in/terms).
