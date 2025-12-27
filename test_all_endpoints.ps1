# Test All API Endpoints - Remote Worker Check-in Tracking System
# Base URL
$baseUrl = "http://localhost:8081"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing All API Endpoints" -ForegroundColor Cyan
Write-Host "Base URL: $baseUrl" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ============================================
# 1. EMPLOYEE MANAGEMENT
# ============================================
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host "1. EMPLOYEE MANAGEMENT ENDPOINTS" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host ""

# 1.1 Create Employee
Write-Host "[1.1] POST /employees - Create Employee" -ForegroundColor Green
$employeeData = @{
    empCode = "EMP001"
    name = "John Doe"
    email = "john.doe@example.com"
    department = "Engineering"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/employees" -Method POST -Body $employeeData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Employee Created" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    $employeeId = $response.id
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 1.2 Get All Employees
Write-Host "[1.2] GET /employees - Get All Employees" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/employees" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 1.3 Get Employee by ID
Write-Host "[1.3] GET /employees/$employeeId - Get Employee by ID" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/employees/$employeeId" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 1.4 Update Employee
Write-Host "[1.4] PUT /employees/$employeeId - Update Employee" -ForegroundColor Green
$updateEmployeeData = @{
    empCode = "EMP001"
    name = "John Doe Updated"
    email = "john.doe.updated@example.com"
    department = "Engineering"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/employees/$employeeId" -Method PUT -Body $updateEmployeeData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Employee Updated" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host ""
Start-Sleep -Seconds 1

# ============================================
# 2. ADMIN USER MANAGEMENT
# ============================================
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host "2. ADMIN USER MANAGEMENT ENDPOINTS" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host ""

# 2.1 Create Admin User
Write-Host "[2.1] POST /admin/create - Create Admin User" -ForegroundColor Green
$adminData = @{
    username = "admin"
    password = "admin123"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/admin/create" -Method POST -Body $adminData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Admin User Created" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    $adminId = $response.id
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 2.2 Get All Admin Users
Write-Host "[2.2] GET /admin - Get All Admin Users" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/admin" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 2.3 Get Admin User by ID
Write-Host "[2.3] GET /admin/$adminId - Get Admin User by ID" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/admin/$adminId" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 2.4 Update Admin User
Write-Host "[2.4] PUT /admin/$adminId - Update Admin User" -ForegroundColor Green
$updateAdminData = @{
    username = "admin_updated"
    password = "newpassword123"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/admin/$adminId" -Method PUT -Body $updateAdminData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Admin User Updated" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host ""
Start-Sleep -Seconds 1

# ============================================
# 3. ATTENDANCE LOG
# ============================================
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host "3. ATTENDANCE LOG ENDPOINTS" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host ""

# 3.1 Create Attendance Log
Write-Host "[3.1] POST /attendancelogs - Create Attendance Log" -ForegroundColor Green
$attendanceLogData = @{
    employeeCode = "EMP001"
    date = "2024-01-15"
    checkInTime = "09:00:00"
    checkOutTime = "17:30:00"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/attendancelogs" -Method POST -Body $attendanceLogData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Attendance Log Created" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    $logId = $response.id
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 3.2 Get All Attendance Logs
Write-Host "[3.2] GET /attendancelogs - Get All Attendance Logs" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/attendancelogs" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 3.3 Update Attendance Log
Write-Host "[3.3] PUT /attendancelogs/$logId - Update Attendance Log" -ForegroundColor Green
$updateLogData = @{
    employeeCode = "EMP001"
    date = "2024-01-15"
    checkInTime = "09:15:00"
    checkOutTime = "17:45:00"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/attendancelogs/$logId" -Method PUT -Body $updateLogData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Attendance Log Updated" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host ""
Start-Sleep -Seconds 1

# ============================================
# 4. DAILY ATTENDANCE SUMMARY
# ============================================
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host "4. DAILY ATTENDANCE SUMMARY ENDPOINTS" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host ""

# 4.1 Create Daily Summary
Write-Host "[4.1] POST /daily-summary/create - Create Daily Summary" -ForegroundColor Green
$summaryData = @{
    employeeCode = "EMP001"
    date = "2024-01-15"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$baseUrl/daily-summary/create" -Method POST -Body $summaryData -ContentType "application/json"
    Write-Host "✓ SUCCESS - Daily Summary Created" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    $summaryEmployeeId = 1
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 4.2 Get Summary by Employee ID (Paginated)
Write-Host "[4.2] GET /daily-summary/employee/1?page=0&size=10 - Get Summary by Employee ID" -ForegroundColor Green
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/daily-summary/employee/1?page=0&size=10" -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Start-Sleep -Seconds 1

# 4.3 Get Summary by Employee Code and Date Range (Paginated)
Write-Host '[4.3] GET /daily-summary/employee/code/EMP001?startDate=2024-01-01&endDate=2024-01-31&page=0&size=10 - Get Summary by Code and Date Range' -ForegroundColor Green
try {
    $uri = "$baseUrl/daily-summary/employee/code/EMP001?startDate=2024-01-01&endDate=2024-01-31&page=0&size=10"
    $response = Invoke-RestMethod -Uri $uri -Method GET
    Write-Host "✓ SUCCESS" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Gray
    $response | ConvertTo-Json -Depth 10
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host ""
Start-Sleep -Seconds 1

# ============================================
# 5. LOGIN
# ============================================
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host "5. LOGIN ENDPOINT" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
Write-Host ""

# 5.1 Get Login Page
Write-Host "[5.1] GET /Login - Get Login Page" -ForegroundColor Green
try {
    $response = Invoke-WebRequest -Uri "$baseUrl/Login" -Method GET -UseBasicParsing
    Write-Host "✓ SUCCESS - Login Page Retrieved" -ForegroundColor Green
    Write-Host "Status Code: $($response.StatusCode)" -ForegroundColor Gray
    Write-Host "Content Type: $($response.Headers['Content-Type'])" -ForegroundColor Gray
    Write-Host "Response Length: $($response.Content.Length) characters" -ForegroundColor Gray
    Write-Host "Response Preview (first 200 chars):" -ForegroundColor Gray
    $response.Content.Substring(0, [Math]::Min(200, $response.Content.Length))
    Write-Host ""
} catch {
    Write-Host "✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ALL TESTS COMPLETED!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

