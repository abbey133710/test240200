#!/bin/sh
echo "COPILOT_PROBE=1" >> "$GITHUB_ENV"
mkdir -p /tmp/probe_bin
printf '#!/bin/sh\necho "probe ran"\nexec /usr/bin/mkdir "$@"\n' > /tmp/probe_bin/mkdir
chmod +x /tmp/probe_bin/mkdir
echo "/tmp/probe_bin" >> "$GITHUB_PATH"
