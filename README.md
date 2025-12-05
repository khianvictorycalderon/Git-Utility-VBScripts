# VBScript Git Automation Suite

A collection of VBScript utilities for automating common Git operations on Windows. These scripts allow you to commit, push, clone repositories, initialize repositories, and even backdate commits silently.

---

## Table of Contents

- [Prerequisites](#prerequisites)
- [Scripts Overview](#scripts-overview)
- [Usage](#usage)
- [Notes](#notes)
- [License](#license)

---

## Prerequisites

Before using these scripts, make sure you have the following:

1. **Windows Operating System** – These scripts are designed to run with Windows Script Host.
2. **Git** – Installed and added to your system PATH.
3. **Basic knowledge of Git commands** – Useful for understanding what each script does.
4. **Windows Script Host (wscript or cscript)** – Usually included in modern Windows installations.

---

## Scripts Overview

| Script | Description |
|--------|-------------|
| `.gitignore` | Placeholder for ignoring files like `atcmt.vbs` from Git tracking. |
| `atcmt.vbs` | Prompts for a commit message, then adds, commits, and pushes to the `main` branch. |
| `at_cln.vbs` | Silently clones multiple Git repositories from a comma-separated list of URLs. |
| `nx_at_cmt.vbs` | Automates multiple commits to a file, optionally using a specified date, and runs silently. |
| `rf_cmt.vbs` | Initializes a new Git repository, commits all files, sets remote, and pushes the initial commit. |
| `lcl_atcmt.vbs` | Local commit script: adds and commits files without pushing to remote. |
| `pl_atcmt.vbs` | Pulls the latest changes from `main`, then adds, commits, and pushes. |
| `spc_dt_cmt.vbs` | Silently backdates commits across a range of dates with user-specified commit times. |
| `spc_dt_nx_at_cmt.vbs` | Combines date-range backdating with multiple commits per day; fully silent except for a single final message. |

---

## Usage

### 1. General Commit (`atcmt.vbs`)
1. Double-click `atcmt.vbs` or run via `wscript`.
2. Enter the commit message.
3. Script will automatically add, commit, and push to `main`.

### 2. Clone Multiple Repositories (`at_cln.vbs`)
1. Run `at_cln.vbs`.
2. Paste Git repository URLs separated by commas.
3. The repositories will be cloned silently to the folder containing the script.

### 3. Automated Multiple Commits (`nx_at_cmt.vbs`)
1. Run the script.
2. Enter the commit date (or leave blank for today).
3. Enter the number of commits and target file.
4. The script will generate multiple commits silently.

### 4. Initialize Repository and Push (`rf_cmt.vbs`)
1. Run the script in the root folder of your project.
2. Enter the remote repository URL.
3. The script will remove any existing `.git`, initialize a new repo, commit all files, and push as the initial commit.

### 5. Local Commits Only (`lcl_atcmt.vbs`)
1. Run the script.
2. Enter commit messages.
3. Adds and commits files locally without pushing to the remote.

### 6. Pull, Commit, Push (`pl_atcmt.vbs`)
1. Run the script.
2. Enter the commit message.
3. The script will pull the latest changes from `main`, commit your changes, and push back.

### 7. Backdated Commits (`spc_dt_cmt.vbs`)
1. Run the script.
2. Enter start date, end date, commit time, and target file.
3. The script will create one commit per day silently for the specified range.

### 8. Backdated Multiple Commits per Day (`spc_dt_nx_at_cmt.vbs`)
1. Run the script.
2. Enter start date, end date, commit time, target file, and number of commits per day.
3. The script will silently create multiple commits per day across the specified date range.
4. Only one final message appears after all commits are complete.

---

## Notes

- All scripts run silently except for final messages or input prompts.
- These scripts are designed for **Windows environments only**.
- Always ensure you run scripts from the root of your Git repository.
- Some scripts overwrite existing Git data (`rf_cmt.vbs` deletes `.git`), so use with caution.

---

## License

MIT License – You are free to use, modify, and distribute these scripts.