# Prospero Trade Links for Chromium

Opens Path of Exile 1 trade searches in Prospero only when you choose to. The extension asks for each link by default. Its settings page has an optional automatic mode. Path of Exile 2 links continue to open in the browser until Prospero supports PoE 2.

## Install from GitHub in Chrome

Follow the [Chrome installation tutorial](INSTALL_CHROME.md). It uses Chrome's **Load unpacked** feature and does not require the Chrome Web Store.

For Edge or Brave development, use the same extension folder and run `register-host.ps1` with `-Browser Edge` or `-Browser Brave`.

## Scope

The extension watches only top-level PoE 1 trade-search navigation on `www.pathofexile.com`. It also recognizes PoE 2 trade URL shapes in code, but does not intercept them yet. This includes links opened by another application in the browser, such as Path of Building.
