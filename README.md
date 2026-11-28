# Prospero Trade Links for Chromium

Adds a small **Open in Prospero** button to Path of Exile 1 trade-search pages. The page stays in your browser until you click it. The button opens the Windows `poetrade:` handler registered by Prospero. An optional setting tries automatic opening; the browser may still ask before launching Prospero. Path of Exile 2 links continue to open in the browser until Prospero supports PoE 2.

## Install from GitHub in Chrome

Follow the [Chrome installation tutorial](INSTALL_CHROME.md). It uses Chrome's **Load unpacked** feature and does not require the Chrome Web Store.

For Edge or Brave development, load the same extension folder. No native messaging host or extension ID registration is needed.

## Scope

The extension runs only on top-level PoE 1 trade-search pages on `www.pathofexile.com`. This includes pages opened by another application in the browser, such as Path of Building. It does not run on PoE 2 pages yet.
