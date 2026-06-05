#!/usr/bin/env bash
# opencode SEO Plugin — Unix Installer (Linux/macOS)
# Installs all SEO skills, scripts, and JS plugin into the opencode global config directory.

set -euo pipefail

PLUGIN_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OPENCODE_DIR="${HOME}/.config/opencode"
SKILL_DIR="${OPENCODE_DIR}/skills"
PLUGIN_DIR="${OPENCODE_DIR}/plugins"
SCRIPT_TARGET="${OPENCODE_DIR}/seo-scripts"

echo "Installing opencode SEO Plugin..."

# 1. Ensure target directories exist
mkdir -p "${SKILL_DIR}" "${PLUGIN_DIR}" "${SCRIPT_TARGET}"

# 2. Install skills → ~/.config/opencode/skills/
echo "  Installing skills..."
for skill in "${PLUGIN_ROOT}/skills/"*/; do
    name="$(basename "${skill}")"
    target="${SKILL_DIR}/${name}"
    if [ -d "${target}" ]; then
        rm -rf "${target}"
    fi
    cp -r "${skill}" "${target}"
    echo "    ✓ ${name}"
done

# 3. Install JS plugin → ~/.config/opencode/plugins/seo.js
if [ -f "${PLUGIN_ROOT}/plugins/seo.js" ]; then
    cp "${PLUGIN_ROOT}/plugins/seo.js" "${PLUGIN_DIR}/seo.js"
    echo "  ✓ Plugin registered: ${PLUGIN_DIR}/seo.js"
fi

# 4. Install Python scripts → ~/.config/opencode/seo-scripts/
echo "  Installing scripts..."
cp -r "${PLUGIN_ROOT}/scripts/"* "${SCRIPT_TARGET}/"
echo "  ✓ Scripts installed: ${SCRIPT_TARGET}"

# 5. Install schema / data reference files
for pair in "schema:seo-schema" "data:seo-data"; do
    src="${PLUGIN_ROOT}/${pair%%:*}"
    dst="${OPENCODE_DIR}/${pair##*:}"
    if [ -d "${src}" ]; then
        mkdir -p "${dst}"
        cp -r "${src}/"* "${dst}/"
        echo "  ✓ ${pair##*:}"
    fi
done

echo ""
echo "opencode SEO Plugin installed!"
echo ""
echo "Usage: 'seo audit <url>' or 'seo technical <url>'"
echo "Scripts path:  \${HOME}/.config/opencode/seo-scripts/"
echo "Env variable:  \$SEO_SCRIPTS (after restart)"
