# Postman Testing Guide for Remote Worker Check-in Tracking System

## Base URL
```
http://localhost:8081
```

## Quick Start

1. **Import Collection** (Recommended):
   - Open Postman
   - Click "Import" button
   - Select the `Postman_Collection.json` file
   - All endpoints will be ready to test!

2. **Manual Setup**:
   - Create a new Postman collection
   - Set base URL variable: `http://localhost:8081`
   - Follow the endpoints below

---

## API Endpoints

### 1. Employee Management (`/employees`)

#### Create Employee
- **Method**: `POST`
- **URL**: `http://localhost:8081/employees`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "empCode": "EMP001",
    "name": "John Doe",
    "email": "john.doe@example.com",
    "department": "Engineering"
}
```

#### Get All Employees
- **Method**: `GET`
- **URL**: `http://localhost:8081/employees`
- **Response**: Array of all employees

#### Get Employee by ID
- **Method**: `GET`
- **URL**: `http://localhost:8081/employees/{id}`
- **Example**: `http://localhost:8081/employees/1`

#### Update Employee
- **Method**: `PUT`
- **URL**: `http://localhost:8081/employees/{id}`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "empCode": "EMP001",
    "name": "John Doe Updated",
    "email": "john.doe.updated@example.com",
    "department": "Engineering"
}
```

---

### 2. Admin User Management (`/admin`)

#### Create Admin User
- **Method**: `POST`
- **URL**: `http://localhost:8081/admin/create`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "username": "admin",
    "password": "admin123"
}
```

#### Get All Admin Users
- **Method**: `GET`
- **URL**: `http://localhost:8081/admin`

#### Get Admin User by ID
- **Method**: `GET`
- **URL**: `http://localhost:8081/admin/{id}`
- **Example**: `http://localhost:8081/admin/1`

#### Update Admin User
- **Method**: `PUT`
- **URL**: `http://localhost:8081/admin/{id}`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "username": "admin_updated",
    "password": "newpassword123"
}
```

---

### 3. Attendance Log (`/attendancelogs`)

#### Create Attendance Log
- **Method**: `POST`
- **URL**: `http://localhost:8081/attendancelogs`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "employeeCode": "EMP001",
    "date": "2024-01-15",
    "checkInTime": "09:00:00",
    "checkOutTime": "17:30:00"
}
```

#### Get All Attendance Logs
- **Method**: `GET`
- **URL**: `http://localhost:8081/attendancelogs`

#### Update Attendance Log
- **Method**: `PUT`
- **URL**: `http://localhost:8081/attendancelogs/{id}`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "employeeCode": "EMP001",
    "date": "2024-01-15",
    "checkInTime": "09:15:00",
    "checkOutTime": "17:45:00"
}
```

---

### 4. Daily Attendance Summary (`/daily-summary`)

#### Create Daily Summary
- **Method**: `POST`
- **URL**: `http://localhost:8081/daily-summary/create`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (JSON):
```json
{
    "employeeCode": "EMP001",
    "date": "2024-01-15"
}
```

#### Get Summary by Employee ID (Paginated)
- **Method**: `GET`
- **URL**: `http://localhost:8081/daily-summary/employee/{id}?page=0&size=10`
- **Query Parameters**:
  - `page`: Page number (0-indexed)
  - `size`: Page size
- **Example**: `http://localhost:8081/daily-summary/employee/1?page=0&size=10`

#### Get Summary by Employee Code and Date Range (Paginated)
- **Method**: `GET`
- **URL**: `http://localhost:8081/daily-summary/employee/code/{code}?startDate=2024-01-01&endDate=2024-01-31&page=0&size=10`
- **Path Parameter**: `code` - Employee code
- **Query Parameters**:
  - `startDate`: Start date (YYYY-MM-DD)
  - `endDate`: End date (YYYY-MM-DD)
  - `page`: Page number (0-indexed)
  - `size`: Page size
- **Example**: `http://localhost:8081/daily-summary/employee/code/EMP001?startDate=2024-01-01&endDate=2024-01-31&page=0&size=10`

---

### 5. Login (`/Login`)

#### Get Login Page
- **Method**: `GET`
- **URL**: `http://localhost:8081/Login`
- **Response**: HTML page

---

## Testing Tips

1. **Start with GET requests** to verify the server is running
2. **Create resources first** (POST) before trying to retrieve/update them
3. **Note the IDs** returned from POST requests - you'll need them for GET/PUT operations
4. **Date Format**: Use `YYYY-MM-DD` format (e.g., "2024-01-15")
5. **Time Format**: Use `HH:mm:ss` format (e.g., "09:00:00")
6. **Check Response Codes**:
   - `200 OK`: Success
   - `201 Created`: Resource created (POST)
   - `404 Not Found`: Resource not found
   - `400 Bad Request`: Invalid request data

## Example Testing Flow

1. **Create an Employee**:
   ```
   POST /employees
   ```

2. **Get the created employee** (use the ID from step 1):
   ```
   GET /employees/1
   ```

3. **Create an Attendance Log** for that employee:
   ```
   POST /attendancelogs
   ```

4. **Get all attendance logs**:
   ```
   GET /attendancelogs
   ```

5. **Create a Daily Summary**:
   ```
   POST /daily-summary/create
   ```

6. **Get summary by employee code**:
   ```
   GET /daily-summary/employee/code/EMP001?startDate=2024-01-01&endDate=2024-01-31&page=0&size=10
   ```

---

## Troubleshooting

- **Connection Refused**: Make sure the Spring Boot server is running on port 8081
- **404 Not Found**: Check the URL path and HTTP method
- **400 Bad Request**: Verify your JSON format is correct
- **Empty Response**: The in-memory storage starts empty - create resources first!


