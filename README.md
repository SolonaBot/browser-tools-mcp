# Browser Tools MCP Setup Guide

## Overview
The Browser Tools MCP requires two components:
1. **Browser Connector Server** - Running on localhost:3025
2. **Chrome Extension** - Installed in Chrome browser

## Quick Setup

### 1. Start the Browser Connector Server
```bash
cd /Users/apple/Documents/Cline/MCP/browser-tools-mcp
./start-browser-connector.sh
```
Or manually:
```bash
./node_modules/.bin/browser-tools-server
```

### 2. Install Chrome Extension
1. Open Chrome extensions page: `chrome://extensions/`
2. Enable "Developer mode" (toggle in top right)
3. Click "Load unpacked"
4. Select folder: `/Users/apple/Documents/Cline/MCP/browser-tools-mcp/chrome-extension`

### 3. Activate Extension
1. Navigate to any website
2. Open DevTools (F12 or Cmd+Option+I)
3. Find and click the "BrowserToolsMCP" tab
4. The extension will auto-connect to the server

## Verification

### Check Server Status
```bash
curl http://localhost:3025/.identity
```
Should return:
```json
{"port":3025,"name":"browser-tools-server","version":"1.2.0","signature":"mcp-browser-connector-24x7"}
```

### Check WebSocket Connection
- Open DevTools console in the BrowserToolsMCP tab
- Look for "Chrome Extension: WebSocket connected" messages
- The server terminal should show WebSocket connection logs

## Troubleshooting

### Extension Not Connecting
1. Ensure browser-tools-server is running on port 3025
2. Refresh the webpage and reopen DevTools
3. Check Chrome extension errors: `chrome://extensions/` → Details → "background page"
4. Verify extension permissions are granted

### Server Issues
1. Check if port 3025 is available: `lsof -i :3025`
2. Restart the browser-tools-server
3. Check for firewall blocking localhost connections

### MCP Connection Issues
- Ensure the MCP server configuration points to the correct port
- Restart the MCP client if needed
- Check MCP logs for connection errors

## Usage
Once properly configured, the Browser Tools MCP provides:
- `takeScreenshot` - Capture browser screenshots
- `getConsoleLogs` - Get console log messages
- `getNetworkLogs` - Get network request logs
- `runAccessibilityAudit` - Run accessibility audits
- `runPerformanceAudit` - Run performance audits
- And more browser automation tools

## Files
- `chrome-extension/` - Chrome extension source code
- `start-browser-connector.sh` - Server startup script
- `install-extension.md` - Detailed installation guide
- `package.json` - Dependencies configuration