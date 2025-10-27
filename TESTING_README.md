# Bank Account API - Testing Resources

This directory contains comprehensive testing resources for the Bank Account REST API built with Spring Boot and JAX-RS.

## Files Included

### 1. **SoapUI_Test_Collection.xml**
   - SoapUI project file with pre-configured test cases
   - Contains all 5 CRUD operations (GET, POST, PUT, DELETE)
   - Ready to import into SoapUI

### 2. **Postman_Collection.json**
   - Postman collection for API testing
   - Includes test assertions and environment variables
   - Can be imported directly into Postman

### 3. **test_api.sh**
   - Bash script for automated API testing with cURL
   - Comprehensive test suite with 10 test cases
   - Color-coded output for easy result verification
   - Executable script for quick testing

### 4. **SOAPUI_TEST_GUIDE.md**
   - Detailed SoapUI testing guide
   - Includes endpoint documentation
   - cURL command examples
   - Troubleshooting tips

## Quick Start

### Prerequisites
- Spring Boot application running on `http://localhost:8082`
- One of the following tools:
  - **SoapUI** (for GUI testing)
  - **Postman** (for GUI testing)
  - **cURL** (for command-line testing)

### Starting the Application

```bash
# From the project directory
sh mvnw spring-boot:run
```

The application will start on `http://localhost:8082` with the API available at `http://localhost:8082/api/banque`

## Testing Options

### Option 1: Using cURL Script (Fastest)
```bash
# Make the script executable
chmod +x test_api.sh

# Run all tests
./test_api.sh
```

**Advantages:**
- No additional tools needed (cURL is pre-installed on macOS)
- Quick validation of all endpoints
- Color-coded results
- Automated test execution

### Option 2: Using SoapUI (Most Professional)
```bash
1. Open SoapUI
2. File → Import Project
3. Select SoapUI_Test_Collection.xml
4. Run test suite or individual test cases
```

**Advantages:**
- Full GUI interface
- Visual request/response comparison
- Test assertions built-in
- Professional test reporting
- Can save test results

### Option 3: Using Postman (Most User-Friendly)
```bash
1. Open Postman
2. File → Import
3. Select Postman_Collection.json
4. Set base_url variable to http://localhost:8082/api/banque
5. Run requests or collections
```

**Advantages:**
- Clean, intuitive interface
- Built-in test assertions
- Environment variable management
- Automatic request formatting

## API Endpoints

### Base URL
```
http://localhost:8082/api/banque
```

### Available Operations

| HTTP Method | Endpoint | Operation | Expected Status |
|-------------|----------|-----------|-----------------|
| GET | `/comptes` | List all accounts | 200 OK |
| POST | `/comptes` | Create new account | 201 Created |
| GET | `/comptes/{id}` | Get specific account | 200 OK |
| PUT | `/comptes/{id}` | Update account | 200 OK |
| DELETE | `/comptes/{id}` | Delete account | 204 No Content |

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

### TypeCompte (Enum Values)
- `COURANT` - Current/Checking Account
- `EPARGNE` - Savings Account

## Test Cases

### 1. Get All Accounts
**Test:** Retrieve all bank accounts from the database
```bash
curl -X GET "http://localhost:8082/api/banque/comptes" \
  -H "Accept: application/json"
```

### 2. Create Account (COURANT)
**Test:** Create a new current account
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -d '{
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

### 3. Create Account (EPARGNE)
**Test:** Create a new savings account
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -d '{
    "solde": 10000.0,
    "dateCreation": "2025-10-26",
    "type": "EPARGNE"
  }'
```

### 4. Get Account by ID
**Test:** Retrieve a specific account
```bash
curl -X GET "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/json"
```

### 5. Update Account
**Test:** Modify account details
```bash
curl -X PUT "http://localhost:8082/api/banque/comptes/1" \
  -H "Content-Type: application/json" \
  -d '{
    "solde": 7500.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }'
```

### 6. Delete Account
**Test:** Remove an account
```bash
curl -X DELETE "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/json"
```

### 7. Error Handling (404)
**Test:** Attempt to get non-existent account
```bash
curl -X GET "http://localhost:8082/api/banque/comptes/99999" \
  -H "Accept: application/json"
```

## Expected Results

### Successful Creation (201)
```json
{
  "id": 1,
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```

### Successful Update (200)
```json
{
  "id": 1,
  "solde": 7500.0,
  "dateCreation": "2025-10-27",
  "type": "EPARGNE"
}
```

### Successful Deletion (204)
- No response body
- Just status code 204

### Not Found Error (404)
```json
{
  "error": "Compte non trouvé avec l'ID : 99999"
}
```

## Troubleshooting

### Connection Refused
**Issue:** Cannot connect to `http://localhost:8082`

**Solution:**
- Verify Spring Boot application is running
- Check port 8082 is not blocked by firewall
- Try: `curl http://localhost:8082/`

### Invalid JSON Error
**Issue:** Bad request when creating/updating

**Solution:**
- Verify date format is `YYYY-MM-DD`
- Verify type is `COURANT` or `EPARGNE`
- Check JSON syntax (use jq to validate)

### 404 Not Found on Update/Delete
**Issue:** Account ID doesn't exist

**Solution:**
- Create an account first
- Use the returned ID from POST response
- List all accounts to find valid IDs

### 500 Internal Server Error
**Issue:** Server error

**Solution:**
- Check application logs
- Verify database connection
- Restart the application

## Test Execution Order

For best results, follow this order:
1. **Test 1:** Get All Comptes (should be empty or contain existing data)
2. **Test 2:** Create Compte (COURANT) - note the ID
3. **Test 3:** Create Compte (EPARGNE)
4. **Test 4:** Get All Comptes (verify creation)
5. **Test 5:** Get Compte by ID (verify specific account)
6. **Test 6:** Update Compte (modify account)
7. **Test 7:** Get Compte After Update (verify changes)
8. **Test 8:** Delete Compte (remove account)
9. **Test 9:** Verify Deletion (confirm 404)
10. **Test 10:** Get Non-existent (test error handling)

## Content Negotiation

The API supports multiple content types:

### JSON (Default)
```bash
curl -H "Content-Type: application/json" \
     -H "Accept: application/json" \
     http://localhost:8082/api/banque/comptes
```

### XML
```bash
curl -H "Content-Type: application/xml" \
     -H "Accept: application/xml" \
     http://localhost:8082/api/banque/comptes
```

## Performance Testing

For load testing, you can modify the cURL script or use Apache JMeter:

```bash
# Simple stress test (10 concurrent requests)
for i in {1..10}; do
  curl -X GET "http://localhost:8082/api/banque/comptes" &
done
wait
```

## Next Steps

1. **Run Initial Tests:** Execute `./test_api.sh` to verify API functionality
2. **Import Collections:** Import into SoapUI or Postman for GUI testing
3. **Review Results:** Check status codes and response data
4. **Add Custom Tests:** Create additional test cases as needed
5. **Automate:** Set up CI/CD integration using test scripts

## Support

For issues or questions:
1. Check the **SOAPUI_TEST_GUIDE.md** for detailed information
2. Review application logs: `target/logs/`
3. Check H2 console: `http://localhost:8082/h2-console`

## Resources

- **API Endpoints:** `/api/banque/*`
- **Application Port:** 8082
- **Database:** H2 (in-memory)
- **Framework:** Spring Boot 3.1.5 + Jersey (JAX-RS)
- **Java Version:** 17

---

**Last Updated:** October 27, 2025
**API Version:** 1.0

