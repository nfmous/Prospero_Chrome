# Install Prospero Trade Links in Chrome from GitHub

This method is free. Chrome requires you to enable **Developer mode** for extensions installed directly from GitHub. Prospero cannot switch that setting on for you.

**Prerequisite:** Install a Prospero build that registers the `poetrade:` link handler. The currently published Prospero release does not include it yet. The extension can be loaded now, but its button will not open Prospero until you update the app.

## 1. Download and extract the extension

1. On the [Prospero_Chrome GitHub page](https://github.com/nfmous/Prospero_Chrome), select **Code → Download ZIP**.
2. Extract the ZIP to a folder you intend to keep, such as `Documents\Prospero_Chrome`. Do not load the ZIP itself.

## 2. Load it in Chrome

1. Enter `chrome://extensions` in Chrome's address bar.
2. Turn on **Developer mode** at the top right.
3. Select **Load unpacked** and choose the extracted folder that contains `manifest.json`.

## 3. Try a trade link

Open a PoE 1 trade search link in Chrome. A small **Open in Prospero** button appears in the bottom-right corner. Click it and approve Chrome's external-app prompt if shown. The trade page remains available in Chrome. The extension's settings page offers an optional automatic mode; Chrome may still ask before launching Prospero. PoE 2 links continue to open normally in Chrome.

Prospero registers the `poetrade:` handler with Windows when you run an updated build. No extension ID, PowerShell script, or default-browser change is needed. If Chrome says no app handles `poetrade:`, update and start Prospero, then try again.
