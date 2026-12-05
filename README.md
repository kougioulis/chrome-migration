# Chrome Migration

[![Shell](https://img.shields.io/badge/shell-bash-121011.svg?logo=gnu-bash&logoColor=white)](scripts/migrate-chromium-to-chrome.sh)
[![Linux](https://img.shields.io/badge/platform-Linux-FCC624.svg?logo=linux&logoColor=black)](#)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)


Painlessly switch from Snap Chromium to Google Chrome on linux, without leaving anything behind.

The script sweeps over your bookmarks, open tabs, history, extensions, saved passwords and logged sessions and passes them over your Chrome installation in one go. Your old Chromium profile gets tucked away safely before anything so no worries on anything being lost.

<img src="assets/transition.png" align="middle" alt="Chromium to Chrome" />


## Under the hood 

1. Peeks for your Chromium profile at `~/snap/chromium/common/chromium`
2. Makes sure both browsers are closed (nothing is touched if they're running)
3. Tucks your current Chrome profile away to `~/.config/google-chrome.backup-<timestamp>`
4. Copies Chromium over to `~/.config/google-chrome`, permissions and all (`cp -a`)
5. Hands ownership to you.


## Quick run

```bash
git clone https://github.com/nkougioulis/chrome-migration.git
cd chrome-migration
chmod +x scripts/migrate-chromium-to-chrome.sh
./scripts/migrate-chromium-to-chrome.sh
```

Close both browsers first if open. Script asks `Continue? [y/N]` before anything. Then start your chrome session:

```bash
google-chrome
```

## Requirements

- Linux + `bash`
- Snap Chromium profile under `~/snap/chromium/common/chromium`
- Google Chrome installed


## License

[GPL-3.0](LICENSE)
