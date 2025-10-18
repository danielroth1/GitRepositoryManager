#!/usr/bin/env python3
"""
Simple test script to demonstrate the benchmarking functionality
"""

import sys
import os
sys.path.append(os.path.dirname(__file__))

from git_repository_manager import GitRepositoryManager, toggle_benchmarking

def main():
    print("🚀 Git Repository Manager - Benchmarking Demo")
    print("=" * 50)
    
    # Create the application
    app = GitRepositoryManager()
    
    print("\n📊 Benchmarking is currently enabled by default.")
    print("To test performance:")
    print("1. Select a folder with many Git repositories")
    print("2. Set branch filters (user or message)")
    print("3. Use Debug menu > Profile Branch Filtering")
    print("4. Watch console output for performance insights")
    
    print("\nDebug menu options:")
    print("- Toggle Benchmarking: Enable/disable performance monitoring")
    print("- Profile Repository Loading: Test repository scanning performance")
    print("- Profile Branch Filtering: Test branch filtering performance")
    
    print("\nBenchmarked methods:")
    print("- update_repository_tree_with_branch_filter")
    print("- _repo_has_matching_branches")
    print("- _build_folder_structure")
    print("- load_branches_if_needed")
    print("- load_branches")
    
    print("\n💡 Tip: Look for these patterns in console output:")
    print("🚀 BENCHMARK: Method execution times")
    print("🔍 Repository filtering details")
    print("⚠️  Slow operations (>100ms)")
    print("📊 Performance summaries")
    
    # Start the application
    app.root.mainloop()

if __name__ == "__main__":
    main()