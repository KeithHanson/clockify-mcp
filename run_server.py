#!/usr/bin/env python3
"""
Simple wrapper script to run the Clockify MCP server
This can be called directly without installation issues
"""
import sys
import os

# Add src directory to path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'src'))

# Now import and run
from clockify_mcp.server import run

if __name__ == "__main__":
    run()
