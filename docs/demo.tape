# Records docs/img/demo.gif. Run from the repo root: vhs docs/demo.tape
Output docs/img/demo.gif

Set FontFamily "JetBrainsMono Nerd Font Mono"
Set FontSize 14
Set Width 860
Set Height 400
Set Padding 16
Set MarginFill "#1e1e2e"
Set Theme "Catppuccin Mocha"
Set TypingSpeed 55ms
Set CursorBlink false

# Build the demo PDFs and expose the local build as `pdfh`.
Hide
Type "./docs/demo/setup.sh"
Enter
Sleep 700ms
Type "export PDFH_CONFIG_FILE=/tmp/pdfh-demo/pdfh.yml"
Enter
Type 'pdfh() { bundle exec exe/pdfh "$@"; }'
Enter
Sleep 400ms
Type "clear"
Enter
Sleep 300ms
Show

Type "pdfh -T"
Enter
Sleep 2s

Type "pdfh --dry"
Enter
Sleep 2.5s

Type "pdfh"
Enter
Sleep 2.5s

Type "cd /tmp/pdfh-demo/PDFs && find . -type f | sort"
Enter
Sleep 2s
