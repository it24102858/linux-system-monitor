## Project Features

- Linux system information monitoring
- CPU, memory and disk usage reporting
- System uptime monitoring
- Memory and disk resource health checks
- Configurable warning and critical thresholds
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
│   └── system-monitor.sh
├── tests/
│   └── test-monitor.sh
├── .gitignore
└── README.md
```

## Requirements

- Linux environment or WSL Ubuntu
- Bash
- Git
- ShellCheck

## Running the Project

Clone the repository:

```bash
git clone https://github.com/it24102858/linux-system-monitor.git
cd linux-system-monitor
```

Make the monitoring script executable:

```bash
chmod +x scripts/system-monitor.sh
```

Run the system monitor:

```bash
./scripts/system-monitor.sh
```

## Running Automated Tests

Make the test script executable:

```bash
chmod +x tests/test-monitor.sh
```

Execute the tests:

```bash
./tests/test-monitor.sh
```

The test suite checks:

1. Monitoring script availability
2. Successful script execution
3. Monitoring report generation
4. Resource health checks
5. Memory and disk monitoring sections

## Code Validation

Check Bash syntax:

```bash
bash -n scripts/system-monitor.sh
bash -n tests/test-monitor.sh
```

Run ShellCheck:

```bash
shellcheck scripts/system-monitor.sh
shellcheck tests/test-monitor.sh
```

## Continuous Integration

This project uses GitHub Actions to automatically:

1. Check out the repository.
2. Install ShellCheck.
3. Validate Bash script syntax.
4. Run ShellCheck.
5. Execute automated tests.

The workflow runs on pushes and pull requests targeting the repository.

## Skills Practised

- Linux command-line operations
- Bash scripting
- Linux resource monitoring
- Shell scripting troubleshooting
- Static code analysis
- Automated testing
- Git and GitHub version control
- GitHub Actions and Continuous Integration (CI)

## Learning Outcomes

This project provided practical experience in developing a Linux monitoring script, validating shell scripts, writing automated tests, configuring a CI pipeline and troubleshooting test failures.
