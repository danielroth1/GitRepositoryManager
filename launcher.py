#!/usr/bin/env python3
"""
Launcher script for Git Repository Manager
"""

import sys
import os

# Add the current directory to the Python path
current_dir = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, current_dir)

# Import and run the main application
from git_repository_manager import GitRepositoryManager

if __name__ == "__main__":
    try:
        app = GitRepositoryManager()
        app.run()
    except KeyboardInterrupt:
        print("\nApplication interrupted by user.")
        sys.exit(0)
    except Exception as e:
        print(f"Error starting application: {e}")
        sys.exit(1)
