#!/usr/bin/env bash
# The kernel mount is released from seaweedfs/seaweedfs since 0.2.13. This runs
# the installer there, with the same environment variables.
set -euo pipefail
case "${SEAWEEDFS_VFS_RELEASE:-}" in
  vfs-*) # a release of this repository, up to 0.2.12: its own installer
    url=https://raw.githubusercontent.com/seaweedfs/artifactory/c1f7cf5bb01b038e798383f6be7d13be259783dd/seaweed-vfs/install.sh ;;
  *)
    url=https://raw.githubusercontent.com/seaweedfs/seaweedfs/master/seaweed-vfs/packaging/install.sh ;;
esac
script=$(curl -fsSL "$url") || { echo "install.sh: error: could not download $url" >&2; exit 1; }
exec bash -c "$script" install.sh
