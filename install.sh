#!/bin/bash
# Install Hermes iA Writer template
# Usage: ./install.sh

set -e

TEMPLATE_NAME="Hermes.iatemplate"
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# Mac App Store (sandboxed) version
IA_WRITER_TEMPLATES="$HOME/Library/Containers/pro.writer.mac/Data/Library/Application Support/iA Writer/Templates"

echo "Installing Hermes iA Writer Template..."
echo ""

# Create Templates directory if it doesn't exist
if [ ! -d "$IA_WRITER_TEMPLATES" ]; then
    echo "→ Creating Templates directory..."
    mkdir -p "$IA_WRITER_TEMPLATES"
    if [ $? -ne 0 ]; then
        echo "✗ Failed to create Templates directory"
        echo "  You may need to install iA Writer first: https://ia.net/writer"
        exit 1
    fi
fi

# Remove existing template if present
if [ -d "$IA_WRITER_TEMPLATES/$TEMPLATE_NAME" ]; then
    echo "→ Removing existing template..."
    rm -rf "$IA_WRITER_TEMPLATES/$TEMPLATE_NAME"
fi

# Copy template
echo "→ Installing template..."
cp -r "$TEMPLATE_DIR" "$IA_WRITER_TEMPLATES/"

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Template installed successfully!"
    echo ""
    echo "Installation location:"
    echo "  $IA_WRITER_TEMPLATES/$TEMPLATE_NAME"
    echo ""
    echo "Next steps:"
    echo "  1. Restart iA Writer if it's currently running"
    echo "  2. Open any markdown file in iA Writer"
    echo "  3. File → Export → PDF/HTML"
    echo "  4. Select 'Hermes' from the template dropdown"
    echo ""
    echo "To uninstall:"
    echo "  rm -rf \"$IA_WRITER_TEMPLATES/$TEMPLATE_NAME\""
else
    echo ""
    echo "✗ Installation failed"
    exit 1
fi
