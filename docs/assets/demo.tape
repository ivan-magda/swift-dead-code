# The README demo: `swift-dead-code check --report` on NetNewsWire at the commit that
# evals/netnewswire uses, with that eval's configuration.
# Regenerate from the repository root with `vhs docs/assets/demo.tape`.
# Needs swift-dead-code, git and swift on PATH, and network access to clone NetNewsWire.

Output docs/assets/demo.gif

Require git
Require swift
Require swift-dead-code

Set Shell bash
Set FontSize 20
Set Width 1200
Set Height 480
Set Padding 24
Set WindowBar Colorful
Set TypingSpeed 40ms

Hide
Type "export REPO=$PWD PS1='NetNewsWire $ ' && cd $(mktemp -d) && git init -q && git fetch -q --depth 1 https://github.com/Ranchero-Software/NetNewsWire aea7795bcc0698ced6f28eba53da886eb6217e64 && git checkout -q FETCH_HEAD && cp $REPO/evals/netnewswire/deadcode.yml .deadcode.yml && clear"
Enter
Wait@180s /NetNewsWire \$$/
Show

Sleep 500ms
Type "# iOS and macOS apps, 41 targets, 17 local packages; no build needed"
Sleep 800ms
Enter
Sleep 300ms
Type "swift-dead-code check --report"
Sleep 600ms
Enter

# The check takes about ten seconds on this project; skip the wait.
Hide
Wait@120s /NetNewsWire \$$/
Show

Sleep 5s
