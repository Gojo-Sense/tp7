#!/bin/bash

# Bank Account API Test Script
# This script tests the REST API endpoints using cURL

BASE_URL="http://localhost:8082/api/banque"
CONTENT_TYPE="Content-Type: application/json"
ACCEPT="Accept: application/json"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== Bank Account API Test Suite ===${NC}\n"

# Test 1: Get All Comptes
echo -e "${YELLOW}Test 1: Get All Comptes${NC}"
echo -e "GET ${BASE_URL}/comptes\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 2: Create a New Compte
echo -e "${YELLOW}Test 2: Create New Compte (COURANT)${NC}"
echo -e "POST ${BASE_URL}/comptes\n"
REQUEST_BODY='{
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}'
echo "Request Body:"
echo "$REQUEST_BODY" | jq .
echo ""
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "${BASE_URL}/comptes" \
  -H "${CONTENT_TYPE}" \
  -H "${ACCEPT}" \
  -d "$REQUEST_BODY")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"

# Extract the ID from the response for further tests
COMPTE_ID=$(echo "$BODY" | jq -r '.id' 2>/dev/null)
if [ "$HTTP_CODE" = "201" ] && [ ! -z "$COMPTE_ID" ] && [ "$COMPTE_ID" != "null" ]; then
    echo -e "${GREEN}✓ Test Passed - Compte ID: $COMPTE_ID${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
    COMPTE_ID=1  # Fallback to ID 1
fi

# Test 3: Create Another Compte (EPARGNE)
echo -e "${YELLOW}Test 3: Create New Compte (EPARGNE)${NC}"
echo -e "POST ${BASE_URL}/comptes\n"
REQUEST_BODY='{
  "solde": 10000.0,
  "dateCreation": "2025-10-26",
  "type": "EPARGNE"
}'
echo "Request Body:"
echo "$REQUEST_BODY" | jq .
echo ""
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "${BASE_URL}/comptes" \
  -H "${CONTENT_TYPE}" \
  -H "${ACCEPT}" \
  -d "$REQUEST_BODY")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "201" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 4: Get All Comptes (After Creation)
echo -e "${YELLOW}Test 4: Get All Comptes (Verify Creation)${NC}"
echo -e "GET ${BASE_URL}/comptes\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 5: Get Compte by ID
echo -e "${YELLOW}Test 5: Get Compte by ID (ID: $COMPTE_ID)${NC}"
echo -e "GET ${BASE_URL}/comptes/${COMPTE_ID}\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes/${COMPTE_ID}" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 6: Update Compte
echo -e "${YELLOW}Test 6: Update Compte (ID: $COMPTE_ID)${NC}"
echo -e "PUT ${BASE_URL}/comptes/${COMPTE_ID}\n"
REQUEST_BODY='{
  "solde": 7500.0,
  "dateCreation": "2025-10-27",
  "type": "EPARGNE"
}'
echo "Request Body:"
echo "$REQUEST_BODY" | jq .
echo ""
RESPONSE=$(curl -s -w "\n%{http_code}" -X PUT "${BASE_URL}/comptes/${COMPTE_ID}" \
  -H "${CONTENT_TYPE}" \
  -H "${ACCEPT}" \
  -d "$REQUEST_BODY")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 7: Get Compte After Update
echo -e "${YELLOW}Test 7: Get Compte After Update (ID: $COMPTE_ID)${NC}"
echo -e "GET ${BASE_URL}/comptes/${COMPTE_ID}\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes/${COMPTE_ID}" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "200" ]; then
    UPDATED_SOLDE=$(echo "$BODY" | jq '.solde' 2>/dev/null)
    if [ "$UPDATED_SOLDE" = "7500" ]; then
        echo -e "${GREEN}✓ Test Passed - Solde updated correctly${NC}\n"
    else
        echo -e "${RED}✗ Test Failed - Solde not updated${NC}\n"
    fi
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 8: Delete Compte
echo -e "${YELLOW}Test 8: Delete Compte (ID: $COMPTE_ID)${NC}"
echo -e "DELETE ${BASE_URL}/comptes/${COMPTE_ID}\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X DELETE "${BASE_URL}/comptes/${COMPTE_ID}" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
if [ ! -z "$BODY" ]; then
    echo "Response Body:"
    echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
fi
if [ "$HTTP_CODE" = "204" ]; then
    echo -e "${GREEN}✓ Test Passed${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

# Test 9: Verify Deletion (Get Deleted Compte)
echo -e "${YELLOW}Test 9: Verify Deletion (Get Deleted Compte - ID: $COMPTE_ID)${NC}"
echo -e "GET ${BASE_URL}/comptes/${COMPTE_ID}\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes/${COMPTE_ID}" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY" | jq . 2>/dev/null || echo "$BODY"
if [ "$HTTP_CODE" = "404" ]; then
    echo -e "${GREEN}✓ Test Passed - Compte successfully deleted${NC}\n"
else
    echo -e "${RED}✗ Test Failed - Compte still exists${NC}\n"
fi

# Test 10: Get Non-existent Compte
echo -e "${YELLOW}Test 10: Get Non-existent Compte${NC}"
echo -e "GET ${BASE_URL}/comptes/99999\n"
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${BASE_URL}/comptes/99999" \
  -H "${ACCEPT}")
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)
echo "Response Code: $HTTP_CODE"
echo "Response Body:"
echo "$BODY"
if [ "$HTTP_CODE" = "404" ]; then
    echo -e "${GREEN}✓ Test Passed - 404 for non-existent ID${NC}\n"
else
    echo -e "${RED}✗ Test Failed${NC}\n"
fi

echo -e "${YELLOW}=== Test Suite Completed ===${NC}\n"

