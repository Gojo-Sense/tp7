#!/usr/bin/env python3

import subprocess
import json
import xml.etree.ElementTree as ET
import sys
import time

BASE_URL = "http://localhost:8082/api/banque"

def test_endpoint(method, endpoint, data=None, description="", accept_type="application/json", content_type="application/json"):
    """Test an API endpoint"""
    url = f"{BASE_URL}{endpoint}"
    cmd = ["curl", "-s", "-w", "\n%{http_code}", "-X", method, url]

    if data:
        cmd.extend(["-H", f"Content-Type: {content_type}", "-d", json.dumps(data)])

    cmd.extend(["-H", f"Accept: {accept_type}"])

    print(f"\n{'='*60}")
    print(f"TEST: {description}")
    print(f"{method} {url}")
    print(f"Accept: {accept_type}")
    if data:
        print(f"Body: {json.dumps(data, indent=2)}")
    print(f"{'='*60}")

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=5)
        lines = result.stdout.strip().split('\n')
        http_code = lines[-1]
        body = '\n'.join(lines[:-1])

        print(f"Response Code: {http_code}")
        print(f"Response Body:\n{body}")

        if http_code.startswith('20'):
            print("✓ Test Passed")
            return True, body
        else:
            print("✗ Test Failed")
            return False, body
    except Exception as e:
        print(f"✗ Error: {e}")
        return False, None

# Run tests
print("\n" + "="*60)
print("BANK ACCOUNT API TEST SUITE - JSON & XML")
print("="*60)

# ========== JSON TESTS ==========
print("\n" + "="*80)
print("SECTION 1: JSON TESTS")
print("="*80)

# Test 1: Get All Comptes (JSON)
test_endpoint("GET", "/comptes", description="Get All Comptes (JSON)", accept_type="application/json")

# Test 2: Create COURANT Account (JSON)
compte_data = {
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
}
success, response = test_endpoint("POST", "/comptes", compte_data, "Create COURANT Account (JSON)", accept_type="application/json")
compte_id = None
if success and response:
    try:
        resp_json = json.loads(response)
        compte_id = resp_json.get("id")
        print(f"Created account with ID: {compte_id}")
    except:
        pass

# Test 3: Create EPARGNE Account (JSON)
compte_data2 = {
    "solde": 10000.0,
    "dateCreation": "2025-10-26",
    "type": "EPARGNE"
}
success2, response2 = test_endpoint("POST", "/comptes", compte_data2, "Create EPARGNE Account (JSON)", accept_type="application/json")
compte_id2 = None
if success2 and response2:
    try:
        resp_json = json.loads(response2)
        compte_id2 = resp_json.get("id")
        print(f"Created second account with ID: {compte_id2}")
    except:
        pass

# Test 4: Get All Comptes After Creation (JSON)
test_endpoint("GET", "/comptes", description="Get All Comptes After Creation (JSON)", accept_type="application/json")

# Test 5: Get Compte by ID (JSON)
if compte_id:
    test_endpoint("GET", f"/comptes/{compte_id}", description=f"Get Compte by ID (JSON - {compte_id})", accept_type="application/json")

# Test 6: Update Compte (JSON)
if compte_id:
    update_data = {
        "solde": 7500.0,
        "dateCreation": "2025-10-27",
        "type": "EPARGNE"
    }
    test_endpoint("PUT", f"/comptes/{compte_id}", update_data, f"Update Compte (JSON - {compte_id})", accept_type="application/json")

# Test 7: Get Compte After Update (JSON)
if compte_id:
    test_endpoint("GET", f"/comptes/{compte_id}", description=f"Get Compte After Update (JSON - {compte_id})", accept_type="application/json")

# ========== XML TESTS ==========
print("\n" + "="*80)
print("SECTION 2: XML TESTS (@XmlRootElement Support)")
print("="*80)

# Test 8: Get All Comptes in XML
test_endpoint("GET", "/comptes", description="Get All Comptes (XML)", accept_type="application/xml")

# Test 9: Get Specific Compte in XML
if compte_id:
    test_endpoint("GET", f"/comptes/{compte_id}", description=f"Get Compte by ID (XML - {compte_id})", accept_type="application/xml")

# Test 10: Create Account with XML Accept Header
compte_data3 = {
    "solde": 3000.0,
    "dateCreation": "2025-10-25",
    "type": "COURANT"
}
success3, response3 = test_endpoint("POST", "/comptes", compte_data3, "Create Account with XML Response (XML)", accept_type="application/xml")
compte_id3 = None
if success3 and response3:
    try:
        # Parse XML response
        root = ET.fromstring(response3)
        compte_id3 = root.findtext("id")
        print(f"Created account with ID from XML: {compte_id3}")
    except Exception as e:
        print(f"Could not parse XML: {e}")

# Test 11: Update Compte and Get XML Response
if compte_id2:
    update_data_xml = {
        "solde": 12500.0,
        "dateCreation": "2025-10-26",
        "type": "COURANT"
    }
    test_endpoint("PUT", f"/comptes/{compte_id2}", update_data_xml, f"Update Compte with XML Response (XML - {compte_id2})", accept_type="application/xml")

# ========== ERROR HANDLING TESTS ==========
print("\n" + "="*80)
print("SECTION 3: ERROR HANDLING TESTS")
print("="*80)

# Test 12: Delete Compte (JSON)
if compte_id:
    test_endpoint("DELETE", f"/comptes/{compte_id}", description=f"Delete Compte (JSON - {compte_id})", accept_type="application/json")

# Test 13: Verify Deletion (should be 404)
if compte_id:
    test_endpoint("GET", f"/comptes/{compte_id}", description=f"Verify Deletion - Expected 404 (JSON - {compte_id})", accept_type="application/json")

# Test 14: Get Non-existent Compte (JSON)
test_endpoint("GET", "/comptes/99999", description="Get Non-existent Compte - Expected 404 (JSON)", accept_type="application/json")

# Test 15: Get Non-existent Compte (XML)
test_endpoint("GET", "/comptes/99999", description="Get Non-existent Compte - Expected 404 (XML)", accept_type="application/xml")

print("\n" + "="*80)
print("TEST SUITE COMPLETED")
print("="*80 + "\n")

