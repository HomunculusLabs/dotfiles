#!/bin/bash
# Start ranger in the projects directory
# Configure PROJECTS_DIR in your shell config or use default
PROJECTS_DIR="${PROJECTS_DIR:-$HOME/projects}"
ranger "$PROJECTS_DIR"