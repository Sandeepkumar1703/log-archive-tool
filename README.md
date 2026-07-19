# Log Archive Tool

A simple Bash utility to archive log directories by compressing them into a timestamped `tar.gz` file and recording each archive event.

## Features

- Accepts a log directory as a command-line argument
- Creates a timestamped archive in `archive/`
- Saves archive events to `archive.log`
- Validates input directory existence
- Creates `archive/` automatically if needed

## Requirements

- Bash shell# Log Archive Tool

A simple Bash CLI utility to archive Linux log directories by compressing them into a timestamped `.tar.gz` file and recording each archive operation in a log file.

This project was built as part of the **roadmap.sh DevOps Projects**.

---

## Features

* Accepts a log directory as a command-line argument.
* Validates that the provided directory exists.
* Compresses the log directory into a timestamped `.tar.gz` archive.
* Stores archives inside an `archive/` directory.
* Automatically creates the `archive/` directory if it does not exist.
* Records each archive operation with the date and time in `archive.log`.
* Displays a success message with the archive location.

---

## Requirements

* Linux/Unix-based operating system
* Bash
* `tar` utility

---

## Project Structure

```text
log-archive-tool/
├── archive/
│   └── logs_archive_YYYYMMDD_HHMMSS.tar.gz
├── archive.log
├── log-archive.sh
└── README.md
```

---

## Installation

Clone the repository:

```bash
git clone https://github.com/Sandeepkumar1703/log-archive-tool.git
```

Navigate to the project directory:

```bash
cd log-archive-tool
```

Make the script executable:

```bash
chmod +x log-archive.sh
```

---

## Usage

Run the script by providing the log directory as an argument:

```bash
./log-archive.sh <log-directory>
```

Example:

```bash
./log-archive.sh /var/log
```

or

```bash
./log-archive.sh testlogs
```

---

## Example

Create a sample log directory:

```bash
mkdir -p testlogs
echo "Error occurred" > testlogs/error.log
echo "System started" > testlogs/system.log
echo "Application running" > testlogs/app.log
```

Run the script:

```bash
./log-archive.sh testlogs
```

Example output:

```text
Archive created successfully.
Location: /home/ubuntu/log-archive-tool/archive/logs_archive_YYYYMMDD_HHMMSS.tar.gz
```

---

## Output

The script generates:

* `archive/logs_archive_YYYYMMDD_HHMMSS.tar.gz`
* `archive.log`

Example log entry:

```text
2026-07-19 13:24:50 Archive created: logs_archive_20260719_132450.tar.gz
```

---

## Error Handling

If no argument is provided:

```bash
./log-archive.sh
```

Output:

```text
Usage: ./log-archive.sh <log-directory>
```

If the specified directory does not exist:

```bash
./log-archive.sh invalid-folder
```

Output:

```text
Directory not found!
```

---

## Tested On

* Ubuntu 26.04 LTS
* AWS EC2 (`t2.micro`)
* Bash
* Git

---

## Roadmap.sh Project

Project URL:

https://roadmap.sh/projects/log-archive-tool

---

## Author

**Sandeep Kumar Prasad**

GitHub: https://github.com/Sandeepkumar1703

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
