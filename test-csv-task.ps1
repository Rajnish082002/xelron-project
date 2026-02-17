# Test Script for CSV to JSON Converter Task
# This script validates Oracle and NOP tests

Write-Host "=== Testing CSV to JSON Converter Task ===" -ForegroundColor Cyan

# Test 1: Build Docker image (if not already built)
Write-Host "`n[1] Building Docker image..." -ForegroundColor Yellow
docker build -t csv-to-json-test ./harbor_tasks/csv-to-json/environment/ 2>&1 | Select-Object -Last 3

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Docker image built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Docker image build failed" -ForegroundColor Red
    exit 1
}

# Test 2: Run Oracle Test (with solution - should PASS)
Write-Host "`n[2] Running Oracle Test (with solution)..." -ForegroundColor Yellow
docker run --rm `
    -v "${PWD}/harbor_tasks/csv-to-json/solution:/solution" `
    -v "${PWD}/harbor_tasks/csv-to-json/tests:/tests" `
    csv-to-json-test `
    bash -c "bash /solution/solve.sh > /dev/null 2>&1 && bash /tests/test.sh" 2>&1 | Select-String -Pattern "passed|failed|ERROR" -Context 0,1

$oracleResult = $LASTEXITCODE
if ($oracleResult -eq 0) {
    Write-Host "✓ Oracle Test PASSED (Score: 1.0)" -ForegroundColor Green
} else {
    Write-Host "✗ Oracle Test FAILED (Score: 0.0)" -ForegroundColor Red
}

# Test 3: Run NOP Test (without solution - should FAIL)
Write-Host "`n[3] Running NOP Test (without solution)..." -ForegroundColor Yellow
docker run --rm `
    -v "${PWD}/harbor_tasks/csv-to-json/tests:/tests" `
    csv-to-json-test `
    bash -c "bash /tests/test.sh 2>&1" 2>&1 | Select-String -Pattern "passed|failed|ERROR|FileNotFoundError" -Context 0,1

$nopResult = $LASTEXITCODE
if ($nopResult -ne 0) {
    Write-Host "✓ NOP Test FAILED as expected (Score: 0.0)" -ForegroundColor Green
} else {
    Write-Host "✗ NOP Test PASSED unexpectedly (Score: 1.0 - THIS IS BAD)" -ForegroundColor Red
}

# Test 4: Show sample output
Write-Host "`n[4] Sample output from solution..." -ForegroundColor Yellow
docker run --rm `
    -v "${PWD}/harbor_tasks/csv-to-json/solution:/solution" `
    csv-to-json-test `
    bash -c "bash /solution/solve.sh 2>&1 && cat /app/output.json | head -n 15"

# Summary
Write-Host "`n=== Test Summary ===" -ForegroundColor Cyan
Write-Host "Oracle Test (should be 1.0): $(if ($oracleResult -eq 0) { '✓ PASS' } else { '✗ FAIL' })" -ForegroundColor $(if ($oracleResult -eq 0) { 'Green' } else { 'Red' })
Write-Host "NOP Test (should be 0.0):    $(if ($nopResult -ne 0) { '✓ PASS' } else { '✗ FAIL' })" -ForegroundColor $(if ($nopResult -ne 0) { 'Green' } else { 'Red' })

if ($oracleResult -eq 0 -and $nopResult -ne 0) {
    Write-Host "`n✓ ALL TESTS PASSED! Task is ready for submission." -ForegroundColor Green
} else {
    Write-Host "`n✗ Some tests failed. Please review the output above." -ForegroundColor Red
}
