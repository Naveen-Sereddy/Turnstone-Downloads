# Turnstone

Practice interviews with your résumé and notes. Type a question, or turn on listening during a mock interview. Press **Assist** when you want a suggested answer.

## Download Turnstone

Sign in to GitHub with an account that has access to **Turnstone Downloads**. If the link opens a 404 page, check which account you are using or ask the person who shared the link for an invitation. You only need access to this downloads repository.

The Windows links below install the **0.3.0 preview**. Choose the installer for your computer.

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

1. In **Settings → Security**, paste the DeepSeek key you received. Under **Issued by**, choose **DeepSeek** and click **Verify key**.
2. On Windows, select your DeepSeek answer model under **Change model**. To use audio, enter the second key, choose **Deepgram (listening)** and click **Verify key**. On Mac, choose an answer model and click **Use for answers**. The provider bills the account that owns the key.
3. In the floating bar, type “What is a database index?” and press **Enter**. To practice with your own material, open **Modes** and add your résumé or notes. Turnstone can read text-based PDFs, Word documents, PowerPoint slides, Markdown, text and common source files.

## Hear the room and the laptop on Windows

1. Open **Turnstone → Settings → Security**. Verify your answer key and choose a model. Then verify a separate **Deepgram** key for listening. Opening the installed app requires no Turnstone account. Live answers and transcription need internet access and working keys.
2. Open **Settings → General → Audio** in Turnstone. Turn on **Microphone** to hear people in the room and **Meeting audio** to hear voices playing on the laptop. Meeting audio is off on a new install. If someone in the room will ask the questions, set **Microphone speaker** to **Room · unverified**. Click **Save preferences**.
3. On the floating bar, click the waveform button **Start Audio Session**. When **Allow audio capture** appears, click it. Keep **Use screen** off if you only want audio. Turnstone sends the enabled audio to Deepgram for transcription.
4. **Try both inputs.** Say a short question near the microphone and check **Transcript**. Then play a spoken question on the laptop and check for those words. Headphones make it easier to tell the two inputs apart. With the question field empty, press **Ctrl+Alt+Enter** (the default Assist shortcut) to get an answer to the question you just heard. Click **Stop recording** when you finish.

**If the microphone is blocked**, open **Windows Settings → Privacy & security → Microphone**. Turn on **Microphone access**, **Let apps access your microphone** and **Let desktop apps access your microphone**. Return to Turnstone and start audio again. Windows uses a shared permission for desktop apps, so you may not see a separate Turnstone switch. [Microsoft microphone guide](https://support.microsoft.com/en-us/windows/privacy/turn-on-app-permissions-for-your-microphone-in-windows)

**On Mac**, verify the Deepgram key in **Security** and click **Use for listening**. Allow the macOS permissions for the audio sources you choose. Typed questions on either platform only need an answer key.

## What has been tested

Both Windows installers passed an installed-app check. On x64 and Arm64, opening Turnstone from the Start menu showed the first-time setup window. The app in the Mac disk image passed 370 of 370 offline checks. Live answers, physical microphones and screen sharing still need testing on the computer you will use.

Both editions support typed questions, follow-ups, transcripts, History and Markdown export. Windows captures the computer’s combined audio output. Mac also lets you choose audio from one app, keep original documents and open an existing Google Drive workspace.

[Release files and SHA-256 checksums](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/tag/desktop-0.3.0-70-preview)

Naveen-Sereddy
