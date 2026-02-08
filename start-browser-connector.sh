#!/bin/bash

# Start Browser Tools MCP Connector Server
cd "$(dirname "$0")"

echo "Starting Browser Tools MCP Connector Server..."
echo "Server will run on localhost:3025"
echo "Press Ctrl+C to stop"
echo ""

# Start the server
./node_modules/.bin/browser-tools-server

echo "Browser Tools MCP Connector Server stopped."