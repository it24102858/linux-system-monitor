#!/bin/bash


# Linux System Monitor - Automated Tests

SCRIPT="./scripts/system-monitor.sh"
passed=0

echo "================================"
echo "       RUNNING TESTS"
echo "================================"

# Test 1: Check whether the script exists
if [ -f "$SCRIPT" ]; then
    echo "PASS: Monitoring script exits"
    ((passed++))
else
    echo "FAIL: Monitoring script not found"
    exit 1
fi

# Test 2: Check whether the script execution
if "$SCRIPT" > /dev/null 2>&1; then
    echo "PASS: Monitoring script executes successfully"
    ((passed++))
else
    echo "FAIL: Monitoring script execution failed"
    exit 1
fi

# Test 3: Check whether the monitoring report is generated
output=$("$SCRIPT")

if echo "$output" | grep -q "SYSTEM HEALTH REPORT"; then
   echo "PASS: Monitoring report is generated"
   ((passed++))
else
   echo "FAIL: Monitoring report was not generated"
   exit 1
fi

# Test 4: Check resource health checks
if echo "$output" | grep -q "Resource Health Checks:"; then
   echo "PASS: Resource health checks exit"
   ((passed++))
else
   echo "FAIL: Resource health checks missing"
   exit 1
fi

# Test 5: Check memory and disk sections
if echo "$output" | grep -q "Memory Usage:" && 
   echo "$output" | grep -q "Disk Usage:"; then
   echo "PASS: Memory and disk section exit"
   ((passed++))
else
   echo "FAIL: Memory or disk section missing"
   exit 1
fi

echo ""
echo "========================="
echo "        TEST SUMMARY"
echo "========================="
echo "Passed: $passed / 5"
