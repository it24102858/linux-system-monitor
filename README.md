# Linux System Monitor

A Bash-based Linux system monitoring project that displays system resource usage, checks resource health, and provides a live terminal dashboard.

Developed and tested using Ubuntu on WSL.

## Project Features

### Original System Monitor
- Linux system information monitoring
- CPU, memory and disk usage reporting
- System uptime monitoring
- Memory and disk resource health checks
- Warning and critical thresholds

### Live Dashboard
- Live CPU usage calculation
- Memory and disk usage monitoring
- Progress bars for resource usage
- Colour-coded health statuses
- System hostname, date and uptime
- CPU model and system resource details
- Automatic refresh every 2 seconds
- One-time execution mode for automated testing

### Development and CI
- Automated Bash script testing
- Bash syntax validation
- ShellCheck static analysis
- GitHub Actions CI automation

## Project Structure

```text
linux-system-monitor/
├── .github/
│   └── workflows/
│       └── ci.yml
├── scripts/
│   ├── system-monitor.sh
│   └── system-monitor-dashboard.sh
├── tests/
│   ├── test-monitor.sh
│   └── test-dashboard.sh
├── .gitignore
└── README.md
```

## Requirements

- Linux environment or WSL Ubuntu
- Bash
- Git
- ShellCheck
- Standard Linux utilities such as `free`, `df`, `uptime` and `lscpu`

## Installation

Clone the repository:

```bash
git clone https://github.com/it24102858/linux-system-monitor.git
cd linux-system-monitor
```

Make the scripts executable:

```bash
chmod +x scripts/system-monitor.sh
chmod +x scripts/system-monitor-dashboard.sh
chmod +x tests/test-monitor.sh
chmod +x tests/test-dashboard.sh
```

## Running the Original System Monitor

```bash
./scripts/system-monitor.sh
```

This script generates a system monitoring report and checks resource health.

## Running the Live Dashboard

Start the live dashboard:

```bash
./scripts/system-monitor-dashboard.sh
```

The dashboard refreshes every 2 seconds.

Press `Ctrl + C` to stop it.

### Run the Dashboard Once

For a single dashboard display:

```bash
./scripts/system-monitor-dashboard.sh --once
```

This mode displays the dashboard once and exits automatically. It is useful for automated testing and CI environments.

## Running Automated Tests

### Original Monitoring Tests

```bash
./tests/test-monitor.sh
```

The original test suite checks:

1. Monitoring script availability
2. Successful script execution
3. Monitoring report generation
4. Resource health checks
5. Memory and disk monitoring sections

### Dashboard Tests

```bash
./tests/test-dashboard.sh
```

The dashboard test suite checks:

1. Dashboard script availability
2. Dashboard executable permissions
3. Successful one-time execution
4. Dashboard heading
5. CPU usage section
6. Memory usage section
7. Disk usage section
8. System information section
9. Invalid argument handling

## Code Validation

### Bash Syntax Validation

```bash
bash -n scripts/system-monitor.sh
bash -n scripts/system-monitor-dashboard.sh
bash -n tests/test-monitor.sh
bash -n tests/test-dashboard.sh
```

### ShellCheck

```bash
shellcheck scripts/system-monitor.sh
shellcheck scripts/system-monitor-dashboard.sh
shellcheck tests/test-monitor.sh
shellcheck tests/test-dashboard.sh
```

## Continuous Integration

This project uses GitHub Actions to automatically:

1. Check out the repository
2. Install ShellCheck
3. Make scripts executable
4. Validate Bash syntax
5. Run ShellCheck
6. Execute original monitoring tests
7. Execute dashboard tests

The workflow runs on pushes and pull requests.

## Skills Practised

- Linux command-line operations
- Bash scripting
- Linux resource monitoring
- CPU usage calculation using `/proc/stat`
- Resource health checks and thresholds
- Shell scripting troubleshooting
- Static code analysis with ShellCheck
- Automated Bash testing
- Git and GitHub version control
- GitHub Actions and Continuous Integration

## Learning Outcomes

This project provided practical experience in developing Linux monitoring scripts, creating a live terminal dashboard, validating Bash scripts, writing automated tests, configuring CI pipelines.
