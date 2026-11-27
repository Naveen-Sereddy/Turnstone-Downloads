# Turnstone

Practice interviews with your résumé and notes. Type a question, or turn on listening during a mock interview. Press **Assist** when you want a suggested answer.

## Download Turnstone

Choose the installer for your computer. You can download it without a GitHub account.

| Computer | Installer |
| --- | --- |
| Windows 11 with an Intel or AMD processor | [Download for Windows x64](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/download/desktop-0.3.0-70-preview/Turnstone-Windows-x64-0.3.0-Setup.exe) |
| Windows 11 with an Arm processor, such as Snapdragon | [Download for Windows Arm64](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/download/desktop-0.3.0-70-preview/Turnstone-Windows-arm64-0.3.0-Setup.exe) |
| Mac with Apple silicon or Intel, running macOS 15 or later | [Download for Mac](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/download/desktop-0.3.0-70-preview/Turnstone-0.3.0-70-universal-preview.dmg) |

## Install on Windows

1. If you are unsure which installer to use, open **Start → Settings → System → About**. Under **System type**, choose the x64 download for an “x64-based processor” or the Arm64 download for an “ARM-based processor.”
2. Open **Downloads** and double-click the Turnstone file ending in `Setup.exe`. It installs the app for your Windows account.
3. Open **Start → Turnstone**. In the setup window, click **Add API keys**.

This preview is unsigned. Windows may show a SmartScreen warning, and managed work or school computers may block the installer. If your device blocks it, contact your administrator. [About SmartScreen](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation)

<a name="maclo-install-cheyadam"></a>

## Install on Mac

1. Open **Apple menu → About This Mac** and check that you have macOS 15 or later.
2. Open the downloaded `.dmg` file. Drag **Turnstone** into **Applications**, then eject the disk image.
3. Open **Applications → Turnstone** and click **Add API keys**. This preview is signed locally and has no Apple notarization. Gatekeeper may block it on a new Mac.

## Ask your first question

1. In **Settings → Security**, paste the API key for your answer service. Choose the service that issued it and click **Verify key**.
2. On Windows, choose a model under **Change model**. On Mac, choose a model and click **Use for answers**. The provider bills the account that owns the key.
3. In the floating bar, type “What is a database index?” and press **Enter**. To practice with your own material, open **Modes** and add your résumé or notes. Turnstone can read text-based PDFs, Word documents, PowerPoint slides, Markdown, text and common source files.

**To use audio**, verify a separate Deepgram key in **Security**. On Mac, click **Use for listening**. Choose your microphone or meeting audio, start listening, then press **Assist** when you want an answer. Typed questions only need an answer key.

## What has been tested

Both Windows installers passed an installed-app check. On x64 and Arm64, opening Turnstone from the Start menu showed the first-time setup window. The app in the Mac disk image passed 370 of 370 offline checks. Live answers, physical microphones and screen sharing still need testing on the computer you will use.

Both editions support typed questions, follow-ups, transcripts, History and Markdown export. Windows captures the computer’s combined audio output. Mac also lets you choose audio from one app, keep original documents and open an existing Google Drive workspace.

[Release files and SHA-256 checksums](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/tag/desktop-0.3.0-70-preview)

Naveen-Sereddy
