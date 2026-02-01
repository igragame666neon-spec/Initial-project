#!/usr/bin/env bash

# Simple project bootstrap script
# Made for quickly creating small test projects

LOG_FILE="bootstrap.log"

log() {
    local msg="$1"
    echo "[ $(date '+%d.%m.%Y %H:%M:%S') ] $msg" >> "$LOG_FILE"
}

error_exit() {
    local msg="$1"
    echo "Error: $msg"
    log "ERROR: $msg"
    exit 1
}

# get project name from first argument if provided
PROJECT_NAME="$1"

# if not — ask user
if [ -z "$PROJECT_NAME" ]; then
    read -r -p "Project name: " PROJECT_NAME
fi

# still empty — stop script
if [ -z "$PROJECT_NAME" ]; then
    error_exit "project name is empty"
fi

echo "Creating project '$PROJECT_NAME'..."
log "Start creating project: $PROJECT_NAME"

# create folders
mkdir -p "$PROJECT_NAME/src"     || error_exit "cannot create src folder"
mkdir -p "$PROJECT_NAME/config"  || error_exit "cannot create config folder"
mkdir -p "$PROJECT_NAME/logs"    || error_exit "cannot create logs folder"

log "folders created"

# create .gitignore if not exists
if [ ! -f "$PROJECT_NAME/.gitignore" ]; then
    cat > "$PROJECT_NAME/.gitignore" <<EOF
logs/
*.log
.env
EOF
    log ".gitignore created"
fi

echo "Done."
log "bootstrap finished"
