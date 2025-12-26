#!/usr/bin/env bash
set -euo pipefail

ansible-galaxy collection install -r collections/requirements.yml
echo "Collections installed."
