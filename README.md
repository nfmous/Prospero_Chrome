# Prospero Trade Links for Chromium

Opens Path of Exile 1 trade searches in Prospero only when you choose to. The extension asks for each link by default. Its settings page has an optional automatic mode. Path of Exile 2 links continue to open in the browser until Prospero supports PoE 2.

## Install for development

1. Use a Prospero build with native trade-link support (`--native-messaging`).
2. Open your browser's extensions page and enable Developer mode. Load this repository as an unpacked extension.
3. Copy the extension ID shown on the extensions page.
4. Run the registration script in PowerShell, for example:

   ```powershell
   .\register-host.ps1 -Browser Chrome -ExtensionId YOUR_EXTENSION_ID -ProsperoPath 'C:\path\to\Prospero.exe'
   ```

   Use `Edge` or `Brave` for those browsers. This registers a per-user native messaging host; Prospero does not become the default browser.

5. Open a `https://www.pathofexile.com/trade/search/...` link. Choose **Open in Prospero** or **Stay in browser**. Automatic mode is available on the prompt and in extension settings.

The browser and Prospero must use the same Windows user account. The native host manifest points to the exact executable path supplied above; rerun the script if that path changes. For a store release, use its published extension ID when registering the host.

## Scope

The extension watches only top-level PoE 1 trade-search navigation on `www.pathofexile.com`. It also recognizes PoE 2 trade URL shapes in code, but does not intercept them yet. This includes links opened by another application in the browser, such as Path of Building.
