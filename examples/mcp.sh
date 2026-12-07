#!/bin/sh
# Talk to the arakhne MCP server with nothing but curl.
# The server is stateless Streamable HTTP and answers in JSON, so there is no session to set up
# and no key: each request stands on its own.
#
#   sh examples/mcp.sh
set -eu
URL="${ARAKHNE_MCP_URL:-https://mcp.arakhne.in/mcp}"

call() {
  curl -sS "$URL" \
    -H 'Content-Type: application/json' \
    -H 'Accept: application/json, text/event-stream' \
    -d "$1"
  echo
  echo
}

# The server's name, version and what it can do.
call '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl-example","version":"1.0"}}}'

# Every tool with its input schema.
call '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'

# Do we deliver to this pincode (Chennai)?
call '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"check_delivery","arguments":{"pincode":"600017"}}}'

# Search the live designs in plain words.
call '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"search_designs","arguments":{"query":"moon","limit":3}}}'
