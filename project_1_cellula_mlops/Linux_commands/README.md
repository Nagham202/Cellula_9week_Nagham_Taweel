# Linux Commands Assignments

Each assignment is a shell script with the commands used, in order. The output of every script is saved in `outputs/`, so the results can be checked without running anything.

| # | Assignment | Script | Output |
|---|---|---|---|
| 01 | Company Directory Structure | `assignment_01.sh` | `outputs/assignment_01_output.txt` |
| 02 | Employee Files Management | `assignment_02.sh` | `outputs/assignment_02_output.txt` |
| 03 | Reading and Analyzing Files | `assignment_03.sh` | `outputs/assignment_03_output.txt` |
| 04 | Finding Specific Files | `assignment_04.sh` | `outputs/assignment_04_output.txt` |
| 05 | Permissions and Links Laboratory | `assignment_05.sh` | `outputs/assignment_05_output.txt` |
| 06 | Redirection and Command Pipelines | `assignment_06.sh` | `outputs/assignment_06_output.txt` |
| 07 | Employee Database Processing | `assignment_07.sh` | `outputs/assignment_07_output.txt` |
| 08 | Process Monitoring and Control | `assignment_08.sh` | `outputs/assignment_08_output.txt` |
| 09 | Automated Project Generator | `project_generator.sh` | `outputs/assignment_09_output.txt` (valid input + the three rejections) |
| 10 | File Information Checker | `file_checker.sh` (test cases: `assignment_10_demo.sh`) | `outputs/assignment_10_output.txt` |
| 11 | Automated File Organizer | `organizer.sh` (sets up Downloads and runs it: `assignment_11.sh`) | `outputs/assignment_11_output.txt` |

## How to run

The scripts were run on Ubuntu 24.04 (in a Docker container on macOS):

```bash
docker run -it --name linux-lab --hostname linux-lab -v "$PWD":/work -w /work ubuntu:24.04 bash
apt update && apt install -y tree procps
bash assignment_01.sh
```

Everything the scripts create (`Company/`, `Reports/`, `ProjectFiles/`, ...) goes into `workspace/`, which is not committed. Assignment 02 builds on the `Company/` folder from Assignment 01, so run 01 first.

The interactive scripts ask for input:

```bash
bash project_generator.sh      # asks for a project name and a number of directories
bash file_checker.sh           # asks for a file or directory path
bash organizer.sh Downloads    # organizes the given folder
```

Note: in a Docker container, a folder shared from macOS reports every file as readable, writable and executable. That's why `assignment_10_demo.sh` creates its test files in `/tmp`, where Linux permissions behave normally.
