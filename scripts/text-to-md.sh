#!/bin/bash
set -euo pipefail

TEXT="$(cat)"
if [ -z "${TEXT//[[:space:]]/}" ]; then
  osascript -e 'display notification "No text was selected." with title "Convert to Markdown"'
  exit 1
fi

FIRST_LINE="$(printf '%s\n' "$TEXT" | head -1 | tr -c '[:alnum:][:space:]-_' ' ' | sed -E 's/^[[:space:]]+|[[:space:]]+$//g' | cut -c1-50)"
if [ -z "$FIRST_LINE" ]; then
  FIRST_LINE="note"
fi

DEFAULT_NAME="$(printf '%s\n' "$FIRST_LINE" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -s '-' | sed -E 's/^-+|-+$//g').md"
if [ "$DEFAULT_NAME" = ".md" ]; then
  DEFAULT_NAME="note.md"
fi

TMPFILE="$(mktemp)"
trap 'rm -f "$TMPFILE"' EXIT
printf '%s' "$TEXT" > "$TMPFILE"

RESULT="$(osascript <<APPLESCRIPT
set textContent to read POSIX file "$TMPFILE"
set defaultName to "$DEFAULT_NAME"

try
  set saveFile to choose file name with prompt "Convert selection to Markdown" default name defaultName
  set filePath to POSIX path of saveFile
  if filePath does not end with ".md" then
    set filePath to filePath & ".md"
  end if

  set fileRef to open for access filePath with write permission
  set eof of fileRef to 0
  write textContent to fileRef as «class utf8»
  close access fileRef
  return filePath
on error errMsg number errNum
  if errNum is -128 then
    return "CANCELLED"
  end if
  error errMsg number errNum
end try
APPLESCRIPT
)"

if [ "$RESULT" = "CANCELLED" ]; then
  exit 0
fi

BASENAME="$(basename "$RESULT")"
osascript <<APPLESCRIPT
display notification "Saved ${BASENAME}" with title "Convert to Markdown"
tell application "Finder" to reveal POSIX file "$RESULT"
APPLESCRIPT
