# Install Prospero Trade Links in Chrome from GitHub

This method is free. Chrome requires you to enable **Developer mode** for extensions installed directly from GitHub. Prospero cannot switch that setting on for you.

**Prerequisite:** Install a Prospero build that supports native trade links. The currently published Prospero release does not include that handoff yet. The extension can be loaded now, but **Open in Prospero** will not work until you update Prospero.

## 1. Download and extract the extension

1. On the [Prospero_Chrome GitHub page](https://github.com/nfmous/Prospero_Chrome), select **Code → Download ZIP**.
2. Extract the ZIP to a folder you intend to keep, such as `Documents\Prospero_Chrome`. Do not load the ZIP itself or move the extracted folder after setup.

## 2. Load it in Chrome

1. Enter `chrome://extensions` in Chrome's address bar.
2. Turn on **Developer mode** at the top right.
3. Select **Load unpacked** and choose the extracted folder that contains `manifest.json`.
4. Find **Prospero Trade Links** on the extensions page and copy its **ID**. It is a 32-letter value.

## 3. Connect the extension to Prospero

1. Open PowerShell in the extracted extension folder. In File Explorer, open the folder, type `powershell` in the address bar, and press Enter.
2. Run this command, replacing the sample ID with the one Chrome displayed:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\register-host.ps1 -Browser Chrome -ExtensionId YOUR_32_LETTER_ID -ProsperoPath 'C:\Program Files\Prospero\Prospero.exe'
   ```

   If Prospero is installed elsewhere, replace the path with the actual `Prospero.exe` location. This writes a connection setting only for your Windows account; it does not change your default browser or require administrator access.

3. Restart Chrome after registering the host.

## 4. Try a trade link

Open a PoE 1 trade search link in Chrome. The extension asks whether to open it in Prospero or stay in Chrome. Its settings page lets you turn on automatic opening later. PoE 2 links continue to open in Chrome until Prospero supports PoE 2.

If **Open in Prospero** reports that the native host is missing, check that the copied extension ID and `Prospero.exe` path are correct, then rerun step 3. Rerun step 3 if you move Prospero or load the extension from a different folder and Chrome assigns a new ID.
