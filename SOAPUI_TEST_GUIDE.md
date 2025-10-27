# SoapUI Test Guide for Bank Account REST API

## Prerequisites
- The Spring Boot application must be running on `http://localhost:8082`
- SoapUI (Open Source or Pro version) installed
- The API base path is `/api/banque`

## Quick Start with SoapUI

### 1. Import the Project
1. Open SoapUI
2. Click `File` → `Import Project`
3. Select `SoapUI_Test_Collection.xml` from this directory
4. Click `OK`

### 2. Available Endpoints

#### Base URL
```
http://localhost:8082/api/banque
```

#### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/comptes` | Get all bank accounts |
| GET | `/comptes/{id}` | Get a specific account by ID |
| POST | `/comptes` | Create a new account |
| PUT | `/comptes/{id}` | Update an existing account |
| DELETE | `/comptes/{id}` | Delete an account |

## Data Model

### Compte (Bank Account)
```json
{
  "id": 1,
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```

### TypeCompte (Account Type)
- `COURANT` - Current Account
- `EPARGNE` - Savings Account

## Test Cases

### Test 1: Get All Comptes (READ)
**Method:** GET  
**URL:** `http://localhost:8082/api/banque/comptes`  
**Expected Response:** 200 OK  
**Response Format:** JSON Array
```json
[
  {
    "id": 1,
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }
]
```

### Test 2: Create New Compte (CREATE)
**Method:** POST  
**URL:** `http://localhost:8082/api/banque/comptes`  
**Content-Type:** `application/json`  
**Request Body:**
```json
{
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```
**Expected Response:** 201 Created  
**Response Body:** The created account with generated ID

### Test 3: Get Compte by ID (READ)
**Method:** GET  
**URL:** `http://localhost:8082/api/banque/comptes/{id}`  
**Path Parameter:** `id` = 1  
**Expected Response:** 200 OK  
**Response Body:**
```json
{
  "id": 1,
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```

### Test 4: Update Compte (UPDATE)
**Method:** PUT  
**URL:** `http://localhost:8082/api/banque/comptes/{id}`  
**Path Parameter:** `id` = 1  
**Content-Type:** `application/json`  
**Request Body:**
```json
{
  "solde": 7500.0,
  "dateCreation": "2025-10-27",
  "type": "EPARGNE"
}
```
**Expected Response:** 200 OK  
**Response Body:** The updated account

### Test 5: Delete Compte (DELETE)
**Method:** DELETE  
**URL:** `http://localhost:8082/api/banque/comptes/{id}`  
**Path Parameter:** `id` = 1  
**Expected Response:** 204 No Content

## Alternative Testing with cURL Commands

If you prefer to test via terminal, use these cURL commands:

### Get All Accounts
```bash
curl -X GET "http://localhost:8082/api/banque/comptes" \
  -H "Accept: application/json"
```

### Create a New Account
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -d '{
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

### Get Account by ID
```bash
curl -X GET "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/json"
```

### Update Account
```bash
curl -X PUT "http://localhost:8082/api/banque/comptes/1" \
  -H "Content-Type: application/json" \
  -d '{
    "solde": 7500.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }'
```

### Delete Account
```bash
curl -X DELETE "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/json"
```

## Running Tests in SoapUI

### Manual Testing
1. Select a test case from the left panel
2. Right-click on the test step and select `Run`
3. View the response in the Response panel

### Automated Test Suite
1. Right-click on "Bank Account API Tests" test suite
2. Click `Run`
3. View results in the Test Runner window

### Assertions
To add assertions to verify responses:
1. Right-click on a test step → `Add Assertion`
2. Select assertion type (e.g., JSON Path Content, Status Code)
3. Configure the assertion
4. Run the test

### Example Assertions

**Status Code = 200**
```
${=expected:200;actual:responseCode}
```

**Response Contains Expected Fields**
```json
{
  "id": { type: "integer" },
  "solde": { type: "number" },
  "dateCreation": { type: "string" },
  "type": { enum: ["COURANT", "EPARGNE"] }
}
```

## API Responses

### Success Responses

#### 200 OK
Standard successful GET request response

#### 201 Created
Successful POST request - returns created resource

#### 204 No Content
Successful DELETE request - no response body

### Error Responses

#### 400 Bad Request
Invalid request data or JSON syntax error

#### 404 Not Found
Account ID does not exist
```json
{
  "error": "Compte non trouvé avec l'ID : {id}"
}
```

#### 500 Internal Server Error
Server-side error during processing

## Environment Configuration

In SoapUI, you can set up environment variables:

1. **Default Environment Settings:**
   - Base URL: `http://localhost:8082/api/banque`
   - Protocol: HTTP
   - Port: 8082

2. **Add Custom Properties:**
   - Right-click project → Properties
   - Add custom properties for reusable values

## Tips for Testing

1. **Test Order:** Follow CRUD sequence (Create → Read → Update → Delete)
2. **Data Dependencies:** Create an account before trying to update/delete it
3. **Content Negotiation:** API supports both JSON and XML
   - Accept: `application/json` (default)
   - Accept: `application/xml` (alternative)
4. **Dates:** Use ISO format `YYYY-MM-DD`
5. **Account Types:** Must be `COURANT` or `EPARGNE`

## Troubleshooting

### Connection Refused
- Ensure the Spring Boot application is running
- Check the port is 8082
- Verify firewall settings

### 404 Not Found on Specific ID
- Create an account first to get a valid ID
- Use the ID returned from the POST response

### Invalid JSON
- Check JSON syntax in request body
- Ensure dateCreation format is `YYYY-MM-DD`
- type must be `COURANT` or `EPARGNE`

### Request Timeout
- Increase timeout in SoapUI settings
- Check server logs for processing delays

## Next Steps

1. Start the Spring Boot application
2. Import `SoapUI_Test_Collection.xml` into SoapUI
3. Run individual test cases to verify API functionality
4. Create additional test cases for edge cases
5. Add assertions to validate responses
6. Set up test suites for automated testing


