# Browser Tools MCP Extension Installation Guide

## Prerequisites
- Browser connector server running on localhost:3025 ✅
- Chrome browser installed ✅

## Installation Steps

### 1. Enable Chrome Developer Mode
1. Open Chrome and navigate to `chrome://extensions/`
2. Enable "Developer mode" in the top right corner
3. Click "Load unpacked"
4. Select the directory: `/Users/apple/Documents/Cline/MCP/browser-tools-mcp/chrome-extension`

### 2. Verify Extension Installation
1. The "BrowserTools MCP" extension should appear in your extensions list
2. Make sure it's enabled (toggle should be blue)

### 3. Activate the Extension
1. Navigate to any webpage (e.g., https://example.com)
2. Open Chrome DevTools (F12 or right-click → Inspect)
3. Look for the "BrowserToolsMCP" tab in DevTools
4. Click on the "BrowserToolsMCP" tab to activate it

### 4. Verify Connection
- The extension will automatically try to connect to ws://localhost:3025/extension-ws
- Check the DevTools console for connection messages
- The browser-tools-server terminal should show WebSocket connection logs

## Troubleshooting
If the extension doesn't connect:
1. Make sure the browser-tools-server is still running
2. Check that localhost:3025 is accessible
3. Refresh the webpage and reopen DevTools
4. Check the extension's background page for errors: chrome://extensions/ → Details → background page

## Testing
Once connected, the Browser Tools MCP should work properly for:
- Screenshots
- Console logs
- Network monitoring
- Element selection