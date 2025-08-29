#!/bin/bash
# test/test.sh
set -e

echo "Testing bats-assert plugin..."

# Install the plugin
mise plugin install bats-assert .

# Test basic functionality
if [[ "$(mise ls-remote bats-assert)" == "" ]]; then
    echo "ERROR: No versions available"
    exit 1
fi

# Test basic functionality
mise install bats-assert@latest
mise use bats-assert@latest

# Verify installation
mise exec bats-assert:tool -- [[ -n "$BATS_LIB_PATH" ]] || { echo "BATS_LIB_PATH is not set"; exit 1; }

# Clean up
mise plugin remove bats-assert

echo "All tests passed!"
