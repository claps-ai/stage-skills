#!/bin/sh
# Starts the MCP server of the STAGE app on this Mac. It holds no part of STAGE and downloads nothing.
for stage in "/Applications/STAGE.app/Contents/Resources/bin/stage" \
  "$HOME/Applications/STAGE.app/Contents/Resources/bin/stage" \
  "$HOME/.local/bin/stage" "/opt/homebrew/bin/stage"
do
  [ -x "$stage" ] && exec "$stage" mcp --lean
done
echo "STAGE is not on this Mac. Get it from https://stage.video/download, then open Claude again." >&2
exit 1
