#!/bin/bash

mkdir -p /local/store/git/eclipse-markdown-viewer-offline

SITE="https://insjang.github.io/eclipse-markdown-viewer/updates/"
DEST="file:/local/store/git/eclipse-markdown-viewer-offline"

/opt/eclipse/2026-09/eclipse/eclipse -nosplash \
  -application org.eclipse.equinox.p2.metadata.repository.mirrorApplication \
  -source "$SITE" \
  -destination "$DEST"

/opt/eclipse/2026-09/eclipse/eclipse -nosplash \
  -application org.eclipse.equinox.p2.artifact.repository.mirrorApplication \
  -source "$SITE" \
  -destination "$DEST"

