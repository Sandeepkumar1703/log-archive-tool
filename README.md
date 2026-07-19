# Log Archive Tool

A simple Bash utility to archive log directories by compressing them into a timestamped `tar.gz` file and recording each archive event.

## Features

- Accepts a log directory as a command-line argument
- Creates a timestamped archive in `archive/`
- Saves archive events to `archive.log`
- Validates input directory existence
- Creates `archive/` automatically if needed

## Requirements

- Bash shell
- `tar` command

## Usage

```bash
./log-archive.sh /var/log
```

## Output

- `archive/logs_archive_YYYYMMDD_HHMMSS.tar.gz`
- `archive.log`

## Example

```bash
mkdir -p testlogs
printf "error" > testlogs/error.log
printf "info" > testlogs/system.log
bash log-archive.sh testlogs
```

This creates:

- `archive/logs_archive_20260719_173012.tar.gz`
- `archive.log` with a new timestamped entry

## Notes

- Run `chmod +x log-archive.sh` to make the script executable
- If no argument is provided, the script prints usage and exits
- If the directory does not exist, the script prints `Directory not found!` and exits
