#!/bin/bash
# Quick setup script for Clockify MCP Server

set -e

echo "=================================="
echo "Clockify MCP Server Setup"
echo "=================================="
echo

# Check Python version
echo "Checking Python version..."
python_version=$(python3 --version 2>&1 | awk '{print $2}')
echo "  Found Python $python_version"

required_version="3.10"
if [ "$(printf '%s\n' "$required_version" "$python_version" | sort -V | head -n1)" != "$required_version" ]; then
    echo "  ⚠️  Warning: Python 3.10+ recommended"
fi

# Check for API key
echo
echo "Checking for Clockify API key..."
if [ -z "$CLOCKIFY_API_KEY" ]; then
    echo "  ⚠️  CLOCKIFY_API_KEY not set"
    echo
    echo "To set your API key:"
    echo "  export CLOCKIFY_API_KEY='your_key_here'"
    echo
    echo "Get your API key from:"
    echo "  https://clockify.me/user/settings"
else
    echo "  ✓ API key found"
fi

# Create virtual environment
echo
echo "Creating virtual environment..."
if [ -d ".venv" ]; then
    echo "  Virtual environment already exists"
else
    python3 -m venv .venv
    echo "  ✓ Virtual environment created"
fi

# Activate and install
echo
echo "Installing dependencies..."
.venv/bin/pip install --upgrade pip -q
.venv/bin/pip install -e . -q

echo
echo "=================================="
echo "Setup Complete!"
echo "=================================="
echo
echo "Next steps:"
echo "  1. Set your API key (if not already set):"
echo "     export CLOCKIFY_API_KEY='your_key_here'"
echo
echo "  2. Activate the virtual environment:"
echo "     source .venv/bin/activate"
echo
echo "  3. Try the example script:"
echo "     python example_usage.py"
echo
echo "  4. Or run the MCP server:"
echo "     clockify-mcp-server"
echo
echo "For MCP client configuration, see MCP_CONFIG_EXAMPLE.md"
echo
