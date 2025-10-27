# Tests XML avec cURL - Étape 10

Ce fichier contient tous les exemples de test pour valider le support XML.

## 1. Tester la récupération de tous les comptes en XML

```bash
curl -X GET "http://localhost:8082/api/banque/comptes" \
  -H "Accept: application/xml" \
  -H "User-Agent: cURL" \
  -v
```

**Réponse attendue (200 OK):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<comptes>
    <compte>
        <id>1</id>
        <solde>5000.0</solde>
        <dateCreation>2025-10-27</dateCreation>
        <type>COURANT</type>
    </compte>
</comptes>
```

## 2. Tester la récupération d'un compte spécifique en XML

```bash
curl -X GET "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/xml" \
  -v
```

**Réponse attendue (200 OK):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

## 3. Créer un compte et récupérer en XML

```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }' \
  -v
```

**Réponse attendue (201 Created):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

## 4. Mettre à jour un compte et récupérer en XML

```bash
curl -X PUT "http://localhost:8082/api/banque/comptes/1" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 7500.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }' \
  -v
```

**Réponse attendue (200 OK):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>7500.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>EPARGNE</type>
</compte>
```

## 5. Supprimer un compte

```bash
curl -X DELETE "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/xml" \
  -v
```

**Réponse attendue (204 No Content):**
```
(Pas de corps de réponse)
```

## 6. Tester un compte inexistant (XML)

```bash
curl -X GET "http://localhost:8082/api/banque/comptes/99999" \
  -H "Accept: application/xml" \
  -v
```

**Réponse attendue (404 Not Found):**
```
Compte non trouvé avec l'ID : 99999
```

## 7. Créer plusieurs comptes - Comparaison JSON vs XML

### Création avec réponse JSON
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "solde": 1000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

**Réponse:**
```json
{"id":1,"solde":1000.0,"dateCreation":"2025-10-27","type":"COURANT"}
```

### Création avec réponse XML
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 1000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

**Réponse:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>2</id>
    <solde>1000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

## 8. Tester les deux types de comptes

### Créer un compte COURANT
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

### Créer un compte EPARGNE
```bash
curl -X POST "http://localhost:8082/api/banque/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 10000.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }'
```

## 9. Script de test automatisé (Bash)

```bash
#!/bin/bash

BASE_URL="http://localhost:8082/api/banque"

echo "=== Test XML Support ==="

# Test 1: Get all in XML
echo -e "\n1. GET all accounts (XML)"
curl -s -X GET "$BASE_URL/comptes" \
  -H "Accept: application/xml" | xmllint --format -

# Test 2: Create and get XML
echo -e "\n2. POST account and get XML response"
RESPONSE=$(curl -s -X POST "$BASE_URL/comptes" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{"solde":5000.0,"dateCreation":"2025-10-27","type":"COURANT"}')
echo "$RESPONSE" | xmllint --format -

# Test 3: Get specific in XML
echo -e "\n3. GET specific account (XML)"
curl -s -X GET "$BASE_URL/comptes/1" \
  -H "Accept: application/xml" | xmllint --format -

# Test 4: Update and get XML
echo -e "\n4. PUT account and get XML response"
curl -s -X PUT "$BASE_URL/comptes/1" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{"solde":7500.0,"dateCreation":"2025-10-27","type":"EPARGNE"}' | xmllint --format -

echo -e "\n=== Tests Completed ==="
```

## 10. Headers HTTP importants

### Pour requêtes XML:
```
Accept: application/xml
Content-Type: application/json  (pour le body)
```

### Pour requêtes JSON:
```
Accept: application/json
Content-Type: application/json
```

## 11. Structure XML de la classe Compte

```
<compte>                           <!-- @XmlRootElement(name="compte") -->
    <id>...</id>                   <!-- @XmlElement(name="id") -->
    <solde>...</solde>             <!-- @XmlElement(name="solde", required=true) -->
    <dateCreation>...</dateCreation>  <!-- @XmlElement(name="dateCreation") + @XmlSchemaType(name="date") -->
    <type>...</type>               <!-- @XmlElement(name="type") -->
</compte>
```

## 12. Annotations XML utilisées

```java
@XmlRootElement(name = "compte")      // Élément racine
@XmlAccessorType(XmlAccessType.FIELD) // Sérialiser les champs
@XmlElement(name = "id")              // Nom de l'élément
@XmlElement(name = "solde", required = true)  // Élément obligatoire
@XmlSchemaType(name = "date")         // Type de schéma XML
```

## 13. Vérifier avec Postman

1. **Nouvelle requête GET**
   - URL: http://localhost:8082/api/banque/comptes
   - Headers → Accept: application/xml
   - Send

2. **Visualiser le XML**
   - Onglet "Preview" ou "Pretty"
   - Le XML s'affiche formaté

3. **Tests avec assertions**
   - Tests → Status code: 200
   - Tests → Response body: contains "<compte>"

## 14. Résumé - Étape 10

✓ @XmlRootElement ajoute le support XML
✓ JAXB gère la sérialisation/désérialisation
✓ Content Negotiation avec Accept header
✓ Support JSON et XML simultanément
✓ Compatible avec SoapUI, Postman, cURL

