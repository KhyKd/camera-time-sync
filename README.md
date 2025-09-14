# Camera Time Update Script

A simple macOS bash script to synchronize the time on budget action cameras that lack network connectivity or RTC battery backup.

## Problem

Many inexpensive action cameras (particularly budget Chinese models) don't maintain accurate time when powered off. They often:
- Reset to a default date/time (like 2015/01/01) when the battery is removed
- Lack WiFi or app connectivity for time synchronization
- Have no internal RTC battery to keep time

This results in photos and videos with incorrect timestamps, making organization and chronological sorting difficult.

## Solution

This script leverages a clever feature built into many of these cameras: they automatically look for a `timeset.txt` file on the SD card root during startup. If found, they read the timestamp, update their internal clock, and delete the file.

## How It Works

1. **Detect External Drives**: The script scans for mounted external volumes (typically your camera's SD card)
2. **User Selection**: Presents a list of available drives for you to choose from
3. **Create Time File**: Generates a `timeset.txt` file with the current system time in the format: `YYYY/MM/DD HH:MM:SS`
4. **File Format**: The script creates the file without any trailing newline to ensure maximum compatibility
5. **Ready for Camera**: The file is written to the SD card root, ready for the camera to read

## Technical Details

- **No Line Ending**: The script uses `printf "%s"` to write the timestamp without any line ending (no LF or CRLF), which provides maximum compatibility across different camera firmwares
- **Format**: Strict `YYYY/MM/DD HH:MM:SS` format (24-hour time)
- **Encoding**: Plain ASCII text compatible with all systems

## Usage

1. Insert your camera's SD card into your Mac
2. Run the script:
   ```bash
   ./update_camera_time.sh
   ```
3. Select your camera's drive from the list
4. Safely eject the SD card
5. Insert the card back into your camera and power it on
6. The camera will automatically read the time and delete the file

## Compatible Cameras

This method has been tested with various budget action cameras that support the `timeset.txt` time synchronization method. Common brands include:
- Generic action cameras often sold on Amazon/eBay/AliExpress
- Various "GoPro-style" budget cameras
- Cameras that reset to 2015/01/01 or similar dates

## Requirements

- macOS (uses macOS-specific mount paths and commands)
- Bash shell
- Write access to the camera's SD card

## Notes

- The script excludes system volumes to prevent accidental selection
- The time file has no trailing newline or carriage return
- The camera automatically deletes `timeset.txt` after reading it
- You need to run this each time the camera loses power for an extended period
- The simple ASCII format without line endings ensures compatibility with cameras expecting either Unix or Windows text formats

## License

MIT License - Feel free to use and modify as needed.