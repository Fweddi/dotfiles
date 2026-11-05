#!/usr/bin/env python3
import plistlib
import sys
import uuid
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
OUTPUT = (
    Path(sys.argv[1])
    if len(sys.argv) > 1
    else ROOT / "Copilot Image Paste.alfredworkflow"
)

HOTKEY = str(uuid.uuid4()).upper()
SCRIPT = str(uuid.uuid4()).upper()

readme = """Install the dotfiles on the Mac, then install pngpaste with:

    brew install pngpaste

Set the Hotkey trigger to Command-V and restrict it to Ghostty in Related Apps.
The workflow preserves normal text pasting. With an image on the clipboard, it
reads the focused Ghostty terminal ID to select the exact container started by
dcf, copies the image into /tmp in that container, then inputs an
@/tmp/copilot-clipboard/... path directly into Ghostty. It also falls back to
matching the terminal's working directory when no dcf session marker exists.

This workflow does not add Docker mounts and supports multiple running
devcontainers.

Set `macos-applescript = true` in Ghostty. Allow Alfred to control Ghostty when
macOS asks.
"""

workflow = {
    "bundleid": "com.fweddi.dotfiles.copilot-image-paste",
    "name": "Copilot Image Paste",
    "category": "Productivity",
    "createdby": "Fweddi dotfiles",
    "description": "Paste clipboard images into Copilot CLI in devcontainers.",
    "disabled": False,
    "version": "1.0",
    "webaddress": "",
    "readme": readme,
    "objects": [
        {
            "uid": HOTKEY,
            "type": "alfred.workflow.trigger.hotkey",
            "version": 1,
            "config": {
                "action": 0,
                "argument": 0,
                "leftcursor": False,
                "modsmode": 0,
            },
        },
        {
            "uid": SCRIPT,
            "type": "alfred.workflow.action.script",
            "version": 2,
            "config": {
                "concurrently": False,
                "escaping": 102,
                "script": 'exec "$HOME/.local/bin/copilot-image-paste"',
                "scriptargtype": 0,
                "scriptfile": "",
                "subtype": "",
                "type": 0,
            },
        },
    ],
    "connections": {
        HOTKEY: [{"destinationuid": SCRIPT, "modifiers": 0, "modifiersubtext": ""}],
    },
    "uidata": {
        HOTKEY: {"xpos": 40, "ypos": 40},
        SCRIPT: {"xpos": 240, "ypos": 40},
    },
}

OUTPUT.parent.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(OUTPUT, "w", zipfile.ZIP_DEFLATED) as package:
    package.writestr("info.plist", plistlib.dumps(workflow, fmt=plistlib.FMT_XML))

print(OUTPUT)
