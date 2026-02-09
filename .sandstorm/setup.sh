#!/bin/bash

# When you change this file, you must take manual action. Read this doc:
# - https://docs.sandstorm.io/en/latest/vagrant-spk/customizing/#setupsh

set -euo pipefail

apt-get install -y unzip

# Install Deno
DENO_VERSION="2.6.8"
curl -fsSL https://deno.land/install.sh | sh -s "v${DENO_VERSION}"

# Add Deno to PATH
export DENO_INSTALL="/opt/.deno"
export PATH="/opt/.deno/bin:$PATH"

mkdir -p /opt/.deno/bin
chmod -R 777 /opt/.deno
cp /root/.deno/bin/deno /opt/.deno/bin/deno

deno --version

exit 0
