#!/bin/bash

# Linux System Monitor Dashboard Tests

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DASHBOARD="$PROJECT_DIR/scripts/system-monitor-dashboard.sh"

OUTPUT=$(mktemp)
trap 'rm -f "$OUTPUT"' EXIT

PASSED=0
FAILED=0

pass() {
    echo "PASS: $1"
    ((PASSED++))
}

fail() {
    echo "FAIL: $1"
    ((FAILED++))
}

echo "================================"
echo "   DASHBOARD AUTOMATED TESTS"
echo "================================"

# Test 1: Dashboard script exists
if [[ -f "$DASHBOARD" ]]; then
    pass "Dashboard script exists"
else
    fail "Dashboard script exists"
fi

# Test 2: Dashboard script is executable
if [[ -x "$DASHBOARD" ]]; then
    pass "Dashboard script is executable"
else
    fail "Dashboard script is executable"
fi

# Test 3: Dashboard runs in one-time mode
if "$DASHBOARD" --once > "$OUTPUT" 2>&1; then
    pass "Dashboard executes successfully"
else
    fail "Dashboard executes successfully"
fi

# Test 4: Dashboard heading exists
if grep -q "LINUX SYSTEM MONITOR" "$OUTPUT"; then
    pass "Dashboard heading is displayed"
else
    fail "Dashboard heading is displayed"
fi

# Test 5: CPU section exists
if grep -q "CPU Usage" "$OUTPUT"; then
    pass "CPU usage section is displayed"
else
    fail "CPU usage section is displayed"
fi

# Test 6: Memory section exists
if grep -q "Memory Usage" "$OUTPUT"; then
    pass "Memory usage section is displayed"
else
    fail "Memory usage section is displayed"
fi

# Test 7: Disk section exists
if grep -q "Disk Usage" "$OUTPUT"; then
    pass "Disk usage section is displayed"
else
    fail "Disk usage section is displayed"
fi

# Test 8: System information exists
if grep -q "SYSTEM INFORMATION" "$OUTPUT"; then
    pass "System information is displayed"
else
    fail "System information is displayed"
fi

# Test 9: Invalid argument is rejected
if "$DASHBOARD" --invalid-option > /dev/null 2>&1; then
    fail "Invalid argument is rejected"
else
    pass "Invalid argument is rejected"
fi

echo ""
echo "================================"
echo "        TEST SUMMARY"
echo "================================"
echo "Passed: $PASSED / 9"
echo "Failed: $FAILED / 9"

if ((FAILED > 0)); then
    exit 1
fi
