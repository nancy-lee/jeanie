#!/bin/bash

# Nova setup script
# Creates necessary directories and user configuration

set -e

echo "Setting up Nova..."

# Create gitignored directories
mkdir -p ideas
mkdir -p archive
mkdir -p .nova/sessions

echo "✓ Created ideas/, archive/, and .nova/sessions/ directories"

# Create .nova/context.md from template if it doesn't exist
if [ ! -f .nova/context.md ]; then
  cp templates/context.md.template .nova/context.md
  echo "✓ Created .nova/context.md (Nova's working file)"
else
  echo "✓ .nova/context.md already exists (skipping)"
fi

echo "✓ .nova/user.md will be created when you run /onboard"

echo ""
echo "✅ Setup complete!"
echo ""
echo "To start using Nova:"
echo "  1. Run: claude"
echo "  2. Type: /onboard (I'll ask you questions to build your context)"
echo "  3. Then say: 'I have a product idea'"
echo ""
echo "Optional: Add this to your ~/.zshrc or ~/.bashrc:"
echo "  nova() {"
echo "    cd $(pwd) && claude"
echo "  }"
echo ""
echo "Then you can start Nova from anywhere with: nova"
