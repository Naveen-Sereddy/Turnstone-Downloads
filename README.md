# Turnstone

Practice interviews with your résumé and notes. Type a question, or turn on listening during a mock interview. Press **Assist** when you want a suggested answer.

## Download Turnstone

**[Download for Windows](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/download/windows-0.3.7-77/Turnstone-Windows-Setup.exe)** · Windows 0.3.7, build 77 release candidate. The installer selects the version for your PC. You can download it without a GitHub account.

[Download for Mac](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/download/desktop-0.3.0-70-preview/Turnstone-0.3.0-70-universal-preview.dmg) · macOS 15 or later, Intel and Apple silicon.

## Install and start on Windows

1. Open the downloaded **Turnstone-Windows-Setup.exe**. It installs for your Windows account.
2. Open **Start → Turnstone**, then choose **Add API keys**.
3. Paste your DeepSeek key. Under **Issued by**, choose **DeepSeek**, then **Verify and save key**. Under **Change model**, choose an available DeepSeek model if one is not already active.
4. Paste your Deepgram key in the same field, choose **Deepgram (listening)**, then **Verify and save key**.
5. Type a practice question in the floating bar and press **Enter**. For a spoken question, click **Start Audio Session**. Click the same button to stop. A fresh recording starts at 0:00.

Press **Assist** or Enter. **Thinking…** appears below the Assist bubble, then the answer starts in the same place. Scroll long answers at your own pace. Review details stay out of the answer window.

Live answers and transcription require internet access. The services bill the accounts that own the keys. This installer is unsigned. If SmartScreen or a workplace policy blocks it, contact your device administrator. [About SmartScreen](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation)

<a name="maclo-install-cheyadam"></a>

## Update Turnstone on Windows

If you have Build 73 or later, open **Settings → About**, then choose **Update and restart** when a new build appears. Turnstone verifies the download, updates your installed copy and reopens the app. If you have an earlier build, close it and run the installer over your current copy.

## Install on Mac

1. Open **Apple menu → About This Mac** and check that you have macOS 15 or later.
2. Open the downloaded `.dmg` file. Drag **Turnstone** into **Applications**, then eject the disk image.
3. Open **Applications → Turnstone** and click **Add API keys**. This preview is signed locally and has no Apple notarization. Gatekeeper may block it on a new Mac.

In **Settings → Security**, verify your DeepSeek key, choose a model and click **Use for answers**. For listening, verify the Deepgram key and click **Use for listening**. Type a question in the floating bar and press **Enter**. In **Modes**, you can add your résumé and practice notes.

## Use screen context and modes on Windows

The picture button includes the selected screen or window when you submit a question. The eye asks Windows to hide Turnstone from supported screen captures while it remains visible to you. The running taskbar button disappears with the eye on and returns when you turn it off. A pinned shortcut remains until you unpin it in Windows. When sharing a window, choose your document or presentation. Selecting Turnstone itself can send its live contents even with the eye on. Check the receiving side in your meeting app before sharing sensitive content.

Use **General chat** to ask questions without a prompt or files. To use your own material, open **Settings → Modes → New Mode**, give it a name and write your instructions or paste the job description in **Mode prompt**. Select **Additional files → Add files** to attach a résumé or other files. Review the selections and click **Save and use Mode**.

## Hear the room and the laptop on Windows

1. Open **Turnstone → Settings → Security**. Verify your answer key and choose a model. Then verify a separate **Deepgram** key for listening. Opening the installed app requires no Turnstone account. Live answers and transcription need internet access and working keys.
2. Open **Settings → General → Audio** in Turnstone. Turn on **Microphone** to hear people in the room and **Meeting audio** to hear voices playing on the laptop. Meeting audio is off on a new install. If someone in the room will ask the questions, set **Microphone speaker** to **Room · unverified**. Click **Save preferences**.
3. On the floating bar, click the waveform button **Start Audio Session**. Keep **Use screen** off if you only want audio. Turnstone sends the enabled audio to Deepgram for transcription.
4. **Try both inputs.** Say a short question near the microphone and check **Transcript**. Then play a spoken question on the laptop and check for those words. Headphones make it easier to tell the two inputs apart. With the question field empty, press **Ctrl+Alt+Enter** (the default Assist shortcut) to get an answer to the question you just heard. Click the same audio button to stop.

**If the microphone is blocked**, open **Windows Settings → Privacy & security → Microphone**. Turn on **Microphone access**, **Let apps access your microphone** and **Let desktop apps access your microphone**. Return to Turnstone and start audio again. Windows uses a shared permission for desktop apps, so you may not see a separate Turnstone switch. [Microsoft microphone guide](https://support.microsoft.com/en-us/windows/privacy/turn-on-app-permissions-for-your-microphone-in-windows)

## Release details

The Windows installer contains native x64 and Arm64 versions. See the release notes for the Windows editions tested, outstanding checks and the SHA-256 checksum. [Windows release notes and checksum](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/tag/windows-0.3.7-77) · [Mac release and checksum](https://github.com/Naveen-Sereddy/Turnstone-Downloads/releases/tag/desktop-0.3.0-70-preview)

Naveen-Sereddy
