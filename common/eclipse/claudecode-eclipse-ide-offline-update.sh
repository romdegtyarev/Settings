#!/bin/bash

mkdir -p /local/store/git/claudecode-eclipse-ide-offline

SITE="https://eilonwy06.github.io/claudecode-eclipse-ide/com.anthropic.claudecode.eclipse.site/"
DEST="file:/local/store/git/claudecode-eclipse-ide-offline"

/opt/eclipse/2026-09/eclipse/eclipse -nosplash \
  -application org.eclipse.equinox.p2.metadata.repository.mirrorApplication \
  -source "$SITE" \
  -destination "$DEST"

/opt/eclipse/2026-09/eclipse/eclipse -nosplash \
  -application org.eclipse.equinox.p2.artifact.repository.mirrorApplication \
  -source "$SITE" \
  -destination "$DEST"

