#!/bin/sh

DIR=$(dirname $0)
TMP_DIR="$DIR/tmp"
mkdir -p "$TMP_DIR" || :
if [ -d "$TMP_DIR" ]; then
    TMP_PARAM="-Djava.io.tmpdir=$TMP_DIR"
fi

exec /usr/bin/java \
  -server -Djava.awt.headless=true \
  $TMP_PARAM \
  -jar "$DIR/jetty-home/start.jar" \
  $@
