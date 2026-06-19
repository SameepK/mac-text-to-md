# Convert to Markdown (macOS Service)

Save selected text from any app as a `.md` file using a system-wide macOS Service.

## What it does

1. Select text anywhere on your Mac (Safari, Notes, PDFs, Terminal, etc.)
2. Trigger **Convert to Markdown** from the Services menu (or a keyboard shortcut)
3. Pick a filename and location in the save dialog
4. The file is saved as UTF-8 Markdown and revealed in Finder

## Install

```bash
git clone https://github.com/SameepK/mac-text-to-md.git
cd mac-text-to-md
chmod +x install.sh scripts/text-to-md.sh
./install.sh
```

## Enable the service

After installing:

1. Open **System Settings** → **Keyboard** → **Keyboard Shortcuts** → **Services**
2. Scroll to **Text**
3. Check **Convert to Markdown**
4. Optional: click the shortcut field and assign something like `⌘⇧M`

## Usage

With text selected:

- **Right-click** → **Services** → **Convert to Markdown**
- Or press your assigned keyboard shortcut

A save dialog opens with a default filename derived from the first line of your selection.

## Uninstall

```bash
rm -f ~/.local/bin/text-to-md
rm -rf ~/Library/Services/Convert\ to\ Markdown.workflow
```

## How it works

| Piece | Role |
| --- | --- |
| `scripts/text-to-md.sh` | Reads selected text, opens save dialog, writes `.md` file |
| `Convert to Markdown.workflow` | macOS Automator Service that passes selected text to the script |
| `install.sh` | Copies both into `~/.local/bin` and `~/Library/Services` |

This uses macOS **Services** (the same mechanism as “Add to Music as a Spoken Track”). No Accessibility permissions are required because the OS passes the selected text directly to the service.

## Notes

- The service receives **plain text** only. Rich formatting from apps is not preserved.
- If you cancel the save dialog, nothing is written.
- Default save location follows the last folder you used in the dialog (macOS behavior).

## Rename to “Convert”

If you prefer the menu item to say **Convert** instead of **Convert to Markdown**, open the installed workflow in Automator and change the service name, or edit:

`~/Library/Services/Convert to Markdown.workflow/Contents/Info.plist`

and change the `NSMenuItem` → `default` value.
