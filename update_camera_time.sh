#!/bin/bash

# Camera Time Update Script
# Creates a timeset.txt file on external drive for camera time synchronization

echo "Camera Time Update Script"
echo "========================="
echo ""

# Find all mounted volumes (excluding system volumes)
echo "Searching for external drives..."
drives=()
while IFS= read -r drive; do
    # Skip system volumes and internal macOS volumes
    if [[ "$drive" == "/Volumes/"* ]]; then
        drives+=("$drive")
    fi
done < <(mount | grep -E "^/dev/disk" | awk '{print $3}')

# Check if any external drives found
if [ ${#drives[@]} -eq 0 ]; then
    echo "No external drives found."
    echo "Please insert your camera's SD card and run this script again."
    exit 1
fi

# Display drives and let user select
echo "Found the following drives:"
echo ""
for i in "${!drives[@]}"; do
    drive_name=$(basename "${drives[$i]}")
    echo "  $((i+1)). $drive_name (${drives[$i]})"
done

echo ""
read -p "Select drive number (1-${#drives[@]}): " selection

# Validate selection
if ! [[ "$selection" =~ ^[0-9]+$ ]] || [ "$selection" -lt 1 ] || [ "$selection" -gt ${#drives[@]} ]; then
    echo "Invalid selection."
    exit 1
fi

# Get selected drive
selected_drive="${drives[$((selection-1))]}"
drive_name=$(basename "$selected_drive")

echo ""
echo "Selected: $drive_name"

# Get current date and time in YYYY/MM/DD HH:MM:SS format
current_date=$(date "+%Y/%m/%d")
current_time=$(date "+%H:%M:%S")
datetime="$current_date $current_time"

# Create timeset.txt file (no newline at end)
timeset_path="$selected_drive/timeset.txt"
printf "%s" "$datetime" > "$timeset_path"

if [ $? -eq 0 ]; then
    echo "✓ Created timeset.txt with: $datetime"
    echo ""
    echo "File location: $timeset_path"
    echo ""
    echo "Next steps:"
    echo "1. Safely eject the drive (diskutil eject \"$selected_drive\")"
    echo "2. Insert the SD card into your camera"
    echo "3. Power on the camera"
    echo "4. The camera will read and delete timeset.txt automatically"
else
    echo "✗ Failed to create timeset.txt"
    exit 1
fi