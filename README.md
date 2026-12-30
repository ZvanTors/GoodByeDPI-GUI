<div align="center">

<h1>🚀 GoodByeDPI GUI</h1>

<p>
<strong>A clean, powerful graphical interface for <a href="https://github.com/ValdikSS/GoodbyeDPI">GoodbyeDPI</a> — bypass Deep Packet Inspection (DPI) and browse freely.</strong>
</p>

<p><em>No command lines. No configuration files. Just click and browse.</em></p>

<br>

<p>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/releases"><img src="https://img.shields.io/badge/version-1.4.0-2563EB?style=for-the-badge&logo=github&logoColor=white" alt="Version"></a>
<a href="https://www.microsoft.com/windows"><img src="https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="Platform"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge&logo=opensourceinitiative&logoColor=white" alt="License"></a>
</p>

<p>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/releases/latest"><img src="https://img.shields.io/badge/%E2%AC%87%20Download-Latest%20Release-FF6B00?style=for-the-badge&logo=github&logoColor=white" alt="Download"></a>
<a href="https://ZvanTors.github.io/GoodByeDPI-GUI/"><img src="https://img.shields.io/badge/🌐%20Landing%20Page-Visit%20Site-89B4FA?style=for-the-badge&logo=githubpages&logoColor=white" alt="Landing Page"></a>
<a href="https://zvantors.github.io/GoodByeDPI-GUI/donate.html"><img src="https://img.shields.io/badge/❤%20Donate-Support%20the%20Project-F38BA8?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Donate"></a>
</p>

<p>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/stargazers"><img src="https://img.shields.io/github/stars/ZvanTors/GoodByeDPI-GUI?style=for-the-badge&logo=github&color=yellow" alt="Stars"></a>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/issues"><img src="https://img.shields.io/github/issues/ZvanTors/GoodByeDPI-GUI?style=for-the-badge&logo=github&color=red" alt="Issues"></a>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki"><img src="https://img.shields.io/badge/📚%20Documentation-Wiki-CBA6F7?style=for-the-badge&logo=gitbook&logoColor=white" alt="Wiki"></a>
<a href="https://github.com/ZvanTors/GoodByeDPI-GUI/discussions"><img src="https://img.shields.io/badge/💬%20Discussions-Join-F9E2AF?style=for-the-badge&logo=github&logoColor=white" alt="Discussions"></a>
</p>

<br>

<img src="assets/Screenshot.png" alt="GoodByeDPI GUI Screenshot" width="720">

</div>

---

<h2>📖 Table of Contents</h2>

<ul>
  <li><a href="#-about">🌟 About</a></li>
  <li><a href="#-features">✨ Features</a></li>
  <li><a href="#-how-to-use">🔽 How to Use</a></li>
  <li><a href="#-building-from-source">🛠 Building from Source</a></li>
  <li><a href="#-project-structure">🏗 Project Structure</a></li>
  <li><a href="#-troubleshooting">🩺 Troubleshooting</a></li>
  <li><a href="#-faq">❓ FAQ</a></li>
  <li><a href="#-contributing">🤝 Contributing</a></li>
  <li><a href="#-license">📄 License</a></li>
  <li><a href="#-support">💝 Support the Project</a></li>
  <li><a href="#-credits">💖 Credits</a></li>
</ul>

---

<h2 id="-about">🌟 About</h2>

<p>
<strong>GoodByeDPI GUI</strong> wraps the powerful <a href="https://github.com/ValdikSS/GoodbyeDPI">GoodbyeDPI</a> command-line tool in a modern, easy-to-use desktop application for Windows.
</p>

<p>
If your ISP blocks websites using <strong>Deep Packet Inspection (DPI)</strong>, this tool helps you bypass it — just like a VPN, but lightweight, local, and free.
</p>

<blockquote>
<p>💡 <strong>Best part:</strong> it doesn't slow down your connection, doesn't affect games, and runs entirely on your machine. No servers, no logs, no subscriptions.</p>
</blockquote>

<p>
🌐 <strong>Visit the <a href="https://ZvanTors.github.io/GoodByeDPI-GUI/">Landing Page</a></strong> · 📚 <strong>Read the <a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki">Wiki</a></strong>
</p>

---

<h2 id="-features">✨ Features</h2>

<table>
  <thead>
    <tr>
      <th>Feature</th>
      <th>Description</th>
    </tr>
  </thead>
  <tbody>
    <tr><td>🖥 <strong>Fully Graphical</strong></td><td>No terminal, no scripts — a clean PySide6 GUI</td></tr>
    <tr><td>⚡ <strong>One-Click Start / Stop</strong></td><td>Activate or deactivate DPI circumvention instantly, with smooth button animations</td></tr>
    <tr><td>🎛 <strong>Mode Cards</strong></td><td>Pick <em>Fast</em> (recommended), <em>Compatible</em>, or <em>Custom</em> from visual cards with badges instead of a dropdown. While a session is running, cards are locked via <code>set_interactive</code> so colors stay sharp — no washed-out disabled look.</td></tr>
    <tr><td>🔧 <strong>Custom Arguments</strong></td><td>Advanced users can pass any GoodbyeDPI flags. The field is read-only while a session is running so mid-run edits can't confuse you.</td></tr>
    <tr><td>📖 <strong>Arguments Guide</strong></td><td>Built-in tabbed reference of every GoodbyeDPI flag with a one-click "add" button</td></tr>
    <tr><td>ℹ️ <strong>About Dialog</strong></td><td>Version badge opens a richer About window: useful links (GitHub, Wiki, Releases, Website, Donate), Powered-by libraries, and credits</td></tr>
    <tr><td>✅ <strong>Live Args Validator</strong></td><td>Real-time feedback on custom arguments — catches typos, missing values, and conflicting flags before you start</td></tr>
    <tr><td>🍞 <strong>In-App Toast Notifications</strong></td><td>Friendly, dismissible notifications for actions like copying logs and toggling auto-start. Each toast has an explicit <strong>×</strong> close button, and the stack is capped at 3 to avoid clutter.</td></tr>
    <tr><td>🎞 <strong>Smooth Window Resize</strong></td><td>Window height animates cleanly when showing or hiding the Custom arguments row (stable delta, no jump)</td></tr>
    <tr><td>🚀 <strong>Auto-Start with Windows</strong></td><td>Optional Task Scheduler integration (with a wait cursor while Windows updates the task)</td></tr>
    <tr><td>📋 <strong>Color-Coded Live Log</strong></td><td>Errors in red, warnings in yellow, and separators in blue — capped at 2000 lines to keep memory flat</td></tr>
    <tr><td>📦 <strong>Single Portable EXE</strong></td><td>Everything bundled — no installation, no dependencies</td></tr>
    <tr><td>🌐 <strong>Auto Update Checker</strong></td><td>Notifies you when a new version is available. While checking, the button shows <em>Checking…</em> and a small network status indicator pulses next to it.</td></tr>
    <tr><td>🛡 <strong>Zero Impact</strong></td><td>Doesn't affect games, streaming, or general traffic</td></tr>
    <tr><td>🔔 <strong>System Tray Support</strong></td><td>Runs quietly in the background. Right-click menu: <strong>Show Window</strong>, Start, Stop, status, and Exit. Double-click the icon also restores the window.</td></tr>
    <tr><td>⏱ <strong>Uptime Counter</strong></td><td>Live session timer with a smooth fade-in animation when the session starts</td></tr>
    <tr><td>🎨 <strong>Modern Dark UI</strong></td><td>Catppuccin-inspired theme with background gradient, rounded cards, floating pill titles, and a native dark title bar</td></tr>
    <tr><td>💾 <strong>Persistent Settings</strong></td><td>Window position, mode, and custom arguments remembered between sessions</td></tr>
    <tr><td>📝 <strong>Runtime Logs</strong></td><td>Structured logs written to <code>%APPDATA%\GoodbyeDPIManager\logs\</code> for post-crash diagnostics</td></tr>
    <tr><td>♻ <strong>Clean Start Failure Recovery</strong></td><td>If GoodbyeDPI fails to start (missing binary, no admin, etc.), the UI fully resets to Stopped — no half-stuck state</td></tr>
  </tbody>
</table>

---

<h2 id="-how-to-use">🔽 How to Use</h2>

<h3>1️⃣ Download</h3>
<p>
Grab the latest <strong><code>GoodByeDPI.GUI.exe</code></strong> from the <a href="https://github.com/ZvanTors/GoodByeDPI-GUI/releases/latest">Releases page</a>.
</p>

<h3>2️⃣ Run</h3>
<p>
Double-click the EXE. Windows will request <strong>administrator privileges</strong> — accept it (required to modify network packets).
</p>

<h3>3️⃣ Pick a Mode Card</h3>

<table>
  <thead>
    <tr>
      <th>Card</th>
      <th>Description</th>
    </tr>
  </thead>
  <tbody>
    <tr><td><code>⚡ Fast — Recommended</code></td><td>Best for most ISPs — reverse fragmentation + fake SEQ (<code>-6</code>)</td></tr>
    <tr><td><code>🛡 Compatible — Fallback</code></td><td>Gentler fragmentation preset (<code>-5</code>)</td></tr>
    <tr><td><code>🔧 Custom</code></td><td>Enter your own GoodbyeDPI arguments manually</td></tr>
  </tbody>
</table>

<h3>4️⃣ Activate</h3>
<p>Click <strong>▶ Start</strong>.</p>

<h3>5️⃣ Browse</h3>
<p>Open your browser and visit any previously blocked site — it should now load instantly. ✅</p>

<h3>6️⃣ Stop (Optional)</h3>
<p>Click <strong>⏹ Stop</strong> when you no longer need the bypass.</p>

<blockquote>
<p><strong>Tip — Custom arguments:</strong> Click the <strong>?</strong> button next to the Custom arguments field to open the built-in <em>Arguments Guide</em> — 5 tabbed categories, live search, and a one-click <strong>+</strong> to add flags. In the <em>Presets</em> tab, <strong>+</strong> replaces the whole line; in all other tabs it appends. The field also validates your input live (<span style="color:#a6e3a1;">✓</span> / <span style="color:#f9e2af;">⚠</span> / <span style="color:#f38ba8;">✕</span>) and warns you about typos or conflicting options. While a session is running the field is <strong>read-only</strong> (edits would not apply until the next Start).</p>
</blockquote>

<blockquote>
<p><strong>Tip — Changing modes:</strong> The Mode Cards are <strong>locked while a session is running</strong> (appearance stays the same; only clicks are blocked). To switch to a different preset, click <strong>⏹ Stop</strong> first, then pick the new card and start again.</p>
</blockquote>

<blockquote>
<p><strong>Tip — Auto-start:</strong> Enable <strong>"Run on Windows startup"</strong> to have GoodByeDPI launch automatically when you log in.</p>
</blockquote>

<blockquote>
<p><strong>Tray:</strong> Closing the window always asks whether to exit or minimize to the system tray. Right-click the tray icon for <strong>Show Window</strong>, Start, Stop, status, or Exit. Double-click the icon also restores the window.</p>
</blockquote>

<blockquote>
<p><strong>About:</strong> Click the version badge in the header to open About — links to GitHub, Wiki, Releases, Website, and Donate, plus Powered-by credits.</p>
</blockquote>

<blockquote>
<p><strong>Logs:</strong> Runtime logs are stored at <code>%APPDATA%\GoodbyeDPIManager\logs\GoodbyeDPIManager.log</code>.</p>
</blockquote>

---

<h2 id="-building-from-source">🛠 Building from Source</h2>

<p>Want to build the EXE yourself? Follow these steps:</p>

<h3>Prerequisites</h3>

<ul>
  <li><strong>Python 3.8+</strong></li>
  <li><strong>Windows 10 / 11 (64-bit)</strong></li>
</ul>

<h3>Steps</h3>

<p><strong>1. Clone the repository</strong></p>

<pre><code>git clone https://github.com/ZvanTors/GoodByeDPI-GUI.git
cd GoodByeDPI-GUI</code></pre>

<p><strong>2. Install dependencies</strong></p>

<pre><code>pip install -r requirements.txt</code></pre>

<p>Or manually:</p>

<pre><code>pip install pyside6 pyinstaller</code></pre>

<p><strong>3. Download GoodbyeDPI</strong> from the <a href="https://github.com/ValdikSS/GoodbyeDPI/releases">official releases</a> and place these files inside the <code>bin/</code> folder:</p>

<ul>
  <li><code>bin/goodbyedpi.exe</code></li>
  <li><code>bin/WinDivert.dll</code></li>
  <li><code>bin/WinDivert64.sys</code></li>
</ul>

<p><strong>4. Add an icon</strong> (optional): place <code>logo.ico</code> inside the <code>assets/</code> folder.</p>

<p><strong>5. Build the EXE</strong></p>

<p><em>Option A — Quick build (copy-paste into CMD):</em></p>

<pre><code>pyinstaller --onefile --windowed --uac-admin --clean ^
  --name "GoodByeDPI GUI" ^
  --add-data "assets;assets" ^
  --add-data "bin;bin" ^
  --add-data "app/ui/qml;app/ui/qml" ^
  --icon=assets/logo.ico ^
  main.py</code></pre>

<p><em>Option B — One-click build script:</em></p>

<p>The repository ships with a <code>build.bat</code> file at the project root. Simply <strong>double-click</strong> it (or run <code>build</code> from CMD) and it will:</p>

<ul>
  <li>Run PyInstaller with the correct flags</li>
  <li>Rename the output from <code>GoodByeDPI GUI.exe</code> to <code>GoodByeDPI.GUI.exe</code></li>
  <li>Show a clear success/failure message</li>
</ul>

<blockquote>
<p>💡 On PowerShell use a backtick <code>`</code> instead of <code>^</code> for line continuation, or put the whole command on a single line.</p>
</blockquote>

<p><strong>6. Find your EXE</strong> in the <code>dist/</code> folder and rename <code>GoodByeDPI GUI.exe</code> to <code>GoodByeDPI.GUI.exe</code> (or just use <code>build.bat</code>, which does this automatically).</p>

<blockquote>
<p>💡 <strong>Optional:</strong> install <a href="https://upx.github.io/">UPX</a> and place <code>upx.exe</code> next to <code>pyinstaller.exe</code> to shave ~10% off the final EXE size. PyInstaller will use it automatically.</p>
</blockquote>

---

<h2 id="-project-structure">🏗 Project Structure</h2>

<p>The codebase uses a clean, modular layout — entry point at the root, application code inside the <code>app/</code> package:</p>

<pre><code>GoodByeDPI-GUI/
├── main.py                     ← entry point (run this)
├── build.bat                   ← one-click build script
├── requirements.txt
├── README.md
├── LICENSE
├── .gitignore
│
├── assets/                     ← visual resources
│   ├── logo.ico
│   └── Screenshot.png
│
├── bin/                        ← runtime binaries &amp; drivers
│   ├── goodbyedpi.exe
│   ├── WinDivert.dll
│   └── WinDivert64.sys
│
├── docs/                       ← GitHub Pages landing page
│   ├── index.html
│   └── donate.html
│
└── app/                        ← application package
    ├── constants.py            ← app constants &amp; mode presets
    ├── settings.py             ← persistent settings (QSettings)
    ├── utils.py                ← helpers (paths, admin check, versions)
    ├── validator.py            ← custom-arguments validator
    │
    ├── core/                   ← services &amp; business logic
    │   ├── controller.py       ← QML backend (properties, signals, slots)
    │   ├── log_model.py        ← live-log list model (capped at 2000 lines)
    │   ├── updater.py          ← GitHub release checker (QThread)
    │   └── logging_setup.py    ← rotating file logger
    │
    └── ui/                     ← presentation layer
        ├── tray.py             ← system tray icon &amp; menu
        └── qml/                ← Qt Quick front end
            ├── Main.qml        ← main window (aurora dark theme)
            ├── Theme.qml       ← design tokens (singleton)
            └── components/     ← cards, buttons, toasts, dialogs,
                                  live log, arguments guide</code></pre>

<p>
<strong>Design notes:</strong>
</p>
<ul>
  <li><strong>UI is declarative</strong> — the Qt Quick (QML) front end in <code>app/ui/qml/</code> binds to the backend and never performs business logic.</li>
  <li><strong>Core is testable</strong> — <code>app/core/</code> exposes state via Qt properties/signals/slots and has no direct dependency on QML items.</li>
  <li><strong>Cross-cutting helpers</strong> (<code>utils</code>, <code>settings</code>, <code>validator</code>, <code>logging_setup</code>) sit at the package root or in <code>core/</code>.</li>
  <li><strong>Bundled resources</strong> are resolved via <code>utils.resource_path()</code>, so paths work both from source and inside a PyInstaller build.</li>
  <li><strong>Landing page</strong> lives in <code>docs/</code> and is served via GitHub Pages.</li>
</ul>

---

<h2 id="-troubleshooting">🩺 Troubleshooting</h2>

<details>
<summary><strong>❌ The program won't start / asks for admin again</strong></summary>
<p>Right-click the EXE → <strong>Run as administrator</strong>. The UAC prompt is expected.</p>
</details>

<details>
<summary><strong>❌ Antivirus flags <code>WinDivert.dll</code></strong></summary>
<p>This is a <strong>false positive</strong>. <code>WinDivert</code> is a legitimate library used by many network tools. Add the EXE (or the entire folder) to your antivirus exclusions.</p>
</details>

<details>
<summary><strong>❌ Websites still don't open</strong></summary>
<ul>
  <li>Try the <code>Compatible</code> card instead of <code>Fast</code>.</li>
  <li>Use <strong>Custom</strong> mode with: <code>-f 2 -e 40 --native-frag --reverse-frag --max-payload</code></li>
  <li>Make sure <strong>no VPN</strong> is currently active.</li>
  <li>Your ISP may use a different filtering method — consider <strong>Cloudflare WARP</strong> as an alternative.</li>
</ul>
</details>

<details>
<summary><strong>❌ Mode Cards don't respond to clicks</strong></summary>
<p>The Mode Cards are intentionally <strong>locked while a session is running</strong> (they keep their normal colors; only interaction is blocked). Changing the mode has no effect until the next Start. Click <strong>⏹ Stop</strong> first, then pick a new card.</p>
</details>

<details>
<summary><strong>❌ Custom arguments field is greyed out / not editable</strong></summary>
<p>While GoodbyeDPI is running, the Custom arguments field is <strong>read-only</strong> on purpose — changes would not apply until you stop and start again. Stop the session to edit arguments.</p>
</details>

<details>
<summary><strong>❌ Window is minimized / I only see the tray icon</strong></summary>
<p>Right-click the tray icon and choose <strong>Show Window</strong>, or double-click the tray icon to restore the main window.</p>
</details>

<details>
<summary><strong>❌ Auto-start isn't working</strong></summary>
<ol>
  <li>Open <strong>Task Scheduler</strong> (<code>taskschd.msc</code>).</li>
  <li>Locate the task named <strong>GoodbyeDPIManager</strong>.</li>
  <li>Make sure <strong>"Run with highest privileges"</strong> is checked.</li>
  <li>If missing, uncheck and re-check the option in the GUI.</li>
</ol>
</details>

<details>
<summary><strong>❌ Update dialog doesn't appear</strong></summary>
<p>The update check runs silently in the background. While it runs, the <strong>🔄 Check for updates</strong> button shows <em>🔄 Checking…</em>, is temporarily disabled, and a small network status indicator pulses next to it. Once it finishes, a toast confirms the result — a new version is available, you're up to date, or the check failed (offline).</p>
</details>

<details>
<summary><strong>❌ <code>ModuleNotFoundError: No module named 'app'</code> (when running from source)</strong></summary>
<p>Run the app <strong>from the project root</strong>, not from inside a subfolder:</p>
<pre><code>cd GoodByeDPI-GUI
python main.py</code></pre>
</details>

<details>
<summary><strong>❌ Where are the log files?</strong></summary>
<p>Runtime logs are written to:</p>
<pre><code>%APPDATA%\GoodbyeDPIManager\logs\GoodbyeDPIManager.log</code></pre>
<p>Paste the path above into Windows Explorer to open it. Logs are rotated automatically (up to 4 files, 1 MB each).</p>
</details>

<p>
📚 For more, see the <a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki/Troubleshooting"><strong>full Troubleshooting Wiki page</strong></a>.
</p>

---

<h2 id="-faq">❓ FAQ</h2>

<details>
<summary><strong>Does this slow down my internet?</strong></summary>
<p>No. GoodbyeDPI only modifies the very first TLS packet of each connection. Your speed and ping stay the same.</p>
</details>

<details>
<summary><strong>Will it affect online games?</strong></summary>
<p>No. Games mostly use UDP, which GoodbyeDPI doesn't touch.</p>
</details>

<details>
<summary><strong>Is it legal?</strong></summary>
<p>This tool is provided for educational and personal use. Check your local laws.</p>
</details>

<details>
<summary><strong>Can I use it with a VPN?</strong></summary>
<p>Yes, but it's usually unnecessary. If the VPN already bypasses filtering, you can stop GoodByeDPI.</p>
</details>

<details>
<summary><strong>Does it work on Windows 7/8?</strong></summary>
<p>Only Windows 10 and 11 are officially supported.</p>
</details>

<p>
📚 For more, see the <a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki/FAQ"><strong>full FAQ Wiki page</strong></a>.
</p>

---

<h2 id="-contributing">🤝 Contributing</h2>

<p>Contributions, bug reports, and feature requests are welcome!</p>

<ol>
  <li>Fork the repository</li>
  <li>Create a feature branch: <code>git checkout -b feature/amazing-feature</code></li>
  <li>Commit your changes: <code>git commit -m "Add amazing feature"</code></li>
  <li>Push to the branch: <code>git push origin feature/amazing-feature</code></li>
  <li>Open a <strong>Pull Request</strong></li>
</ol>

<p>Please make sure your code follows the existing style and includes comments where necessary.</p>

<p>
🏗 Want to understand the codebase first? Read the <a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki/Architecture"><strong>Architecture Wiki page</strong></a>.
</p>

---

<h2 id="-license">📄 License</h2>

<p>
This project is licensed under the <strong>MIT License</strong> — see the <a href="LICENSE">LICENSE</a> file for details.
</p>

---

<h2 id="-support">💝 Support the Project</h2>

<p>
<strong>GoodByeDPI GUI</strong> is free, open source, and built with ❤️ in my spare time.<br>
If it helped you bypass censorship and browse freely, consider supporting its development.<br>
Every contribution — no matter how small — keeps the project alive and improving. 🙏
</p>

<br>

<div align="center">

<p>
<a href="https://zvantors.github.io/GoodByeDPI-GUI/donate.html">
<img src="https://img.shields.io/badge/❤%20Donate-Support%20the%20Project-F38BA8?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Donate">
</a>
</p>

<br>

<p>
Click the button above to view all supported networks<br>
<strong>TRX</strong> · <strong>USDT (TRC-20 / BEP-20)</strong> · <strong>BTC</strong> · <strong>ETH</strong> · <strong>BNB</strong>
</p>

<br>

<p>
<strong>Thank you for your support!</strong> 🌟<br>
<em>Every donation fuels late-night coding sessions and new features.</em>
</p>

</div>

---

<h2 id="-credits">💖 Credits</h2>

<ul>
  <li><strong><a href="https://github.com/ValdikSS/GoodbyeDPI">GoodbyeDPI</a></strong> by <a href="https://github.com/ValdikSS">ValdikSS</a> — the core circumvention engine.</li>
  <li><strong><a href="https://pypi.org/project/PySide6/">PySide6</a></strong> — the Qt bindings powering the GUI.</li>
  <li><strong><a href="https://www.reqrypt.org/windivert.html">WinDivert</a></strong> — the Windows packet interception library.</li>
  <li><strong>Made with ❤️ by <a href="https://github.com/ZvanTors">AmooReza (WhiteDNS)</a></strong></li>
</ul>

---

<div align="center">

<h3>⭐ If this project helped you, please give it a star!</h3>

<p>
<a href="https://star-history.com/#ZvanTors/GoodByeDPI-GUI&Date"><img src="https://api.star-history.com/svg?repos=ZvanTors/GoodByeDPI-GUI&type=Date" alt="Star History"></a>
</p>

<br>

<p>
🌐 <strong><a href="https://ZvanTors.github.io/GoodByeDPI-GUI/">Landing Page</a></strong>
&nbsp;·&nbsp;
📚 <strong><a href="https://github.com/ZvanTors/GoodByeDPI-GUI/wiki">Wiki</a></strong>
&nbsp;·&nbsp;
💬 <strong><a href="https://github.com/ZvanTors/GoodByeDPI-GUI/discussions">Discussions</a></strong>
</p>

<br>

<p><strong>Happy browsing — without borders.</strong> 🌍</p>

</div>