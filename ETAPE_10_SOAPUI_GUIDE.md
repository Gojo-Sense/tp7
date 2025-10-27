# Guide - Tester l'Étape 10 avec SoapUI

## Résumé Étape 10

L'Étape 10 ajoute le support XML à l'API REST en utilisant l'annotation `@XmlRootElement`. 
Cela permet aux clients de recevoir les données en format XML.

---

## 1. Préparer SoapUI pour les tests XML

### 1.1 Importer le projet SoapUI

1. Ouvrir SoapUI
2. **File** → **Import Project**
3. Sélectionner: `SoapUI_Test_Collection.xml`
4. Cliquer **OK**

### 1.2 Créer une nouvelle requête XML

1. Dans le projet, créer une **New Test Case**: "XML Tests"
2. Ajouter un **Test Step** → **REST Request**
3. Nommer: "GET Comptes XML"
4. Configurer:
   - **Method**: GET
   - **URI**: http://localhost:8082/api/banque/comptes
   - **Headers**: 
     - Accept: `application/xml`

---

## 2. Test Cases pour l'Étape 10

### Test Case 1: GET Tous les Comptes (XML)

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes
- **Headers**:
  - Accept: `application/xml`

**Assertions à ajouter:**
```
Status = 200
Response contains = <compte>
Response contains = <id>
Response contains = <solde>
Response contains = <dateCreation>
Response contains = <type>
```

**Réponse attendue:**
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

---

### Test Case 2: GET Compte par ID (XML)

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes/1
- **Headers**:
  - Accept: `application/xml`

**Assertions:**
```
Status = 200
XPath Match = //compte/id = 1
XPath Match = //compte/solde > 0
XPath Match = //compte/type != ""
```

**Réponse attendue:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

---

### Test Case 3: POST Créer Compte (Réponse XML)

**Configuration:**
- **Method**: POST
- **URL**: http://localhost:8082/api/banque/comptes
- **Headers**:
  - Content-Type: `application/json`
  - Accept: `application/xml`
- **Body**:
```json
{
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```

**Assertions:**
```
Status = 201
Response contains = <compte>
Response contains = <id>
XPath Match = //compte/solde = 5000.0
XPath Match = //compte/type = COURANT
```

**Réponse attendue:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

---

### Test Case 4: PUT Mettre à jour (Réponse XML)

**Configuration:**
- **Method**: PUT
- **URL**: http://localhost:8082/api/banque/comptes/1
- **Headers**:
  - Content-Type: `application/json`
  - Accept: `application/xml`
- **Body**:
```json
{
  "solde": 7500.0,
  "dateCreation": "2025-10-27",
  "type": "EPARGNE"
}
```

**Assertions:**
```
Status = 200
XPath Match = //compte/solde = 7500.0
XPath Match = //compte/type = EPARGNE
```

**Réponse attendue:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>7500.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>EPARGNE</type>
</compte>
```

---

### Test Case 5: Comparaison JSON vs XML

#### 5.1 GET JSON

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes
- **Headers**:
  - Accept: `application/json`

**Réponse:**
```json
[
  {"id":1,"solde":5000.0,"dateCreation":"2025-10-27","type":"COURANT"}
]
```

#### 5.2 GET XML

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes
- **Headers**:
  - Accept: `application/xml`

**Réponse:**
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

---

### Test Case 6: Gestion d'erreurs XML

#### 6.1 Account inexistant (XML)

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes/99999
- **Headers**:
  - Accept: `application/xml`

**Assertions:**
```
Status = 404
Response contains = non trouvé
```

#### 6.2 Account inexistant (JSON)

**Configuration:**
- **Method**: GET
- **URL**: http://localhost:8082/api/banque/comptes/99999
- **Headers**:
  - Accept: `application/json`

**Assertions:**
```
Status = 404
Response contains = non trouvé
```

---

## 3. Ajouter des Assertions XPath dans SoapUI

### 3.1 Assertion XPath Existe

1. Right-click sur le test step
2. **Add Assertion** → **XPath Match**
3. **XPath Expression**: `//compte`
4. **Expected Value**: (laisser vide pour juste vérifier l'existence)

### 3.2 Assertion XPath Valeur

1. **XPath Expression**: `//compte/solde`
2. **Expected Value**: `5000.0`

### 3.3 Assertion XPath Comparaison

1. **XPath Expression**: `//compte/id[. > 0]`
2. Ceci vérifie que l'ID est > 0

---

## 4. Créer un Test Suite pour Étape 10

### Structure recommandée:

```
Test Suite: Étape 10 - XML Support
├── Test Case: JSON Tests (5 tests)
│   ├── GET All JSON
│   ├── POST Create JSON
│   ├── GET by ID JSON
│   ├── PUT Update JSON
│   └── DELETE JSON
├── Test Case: XML Tests (5 tests)
│   ├── GET All XML
│   ├── POST Create XML
│   ├── GET by ID XML
│   ├── PUT Update XML
│   └── Error Handling XML
└── Test Case: Comparison (2 tests)
    ├── JSON vs XML Response
    └── Content Negotiation
```

---

## 5. Exécuter les Tests

### 5.1 Exécuter un test individuel

1. Sélectionner le test dans l'arbre
2. **Run** (Ctrl+Enter) ou bouton Run

### 5.2 Exécuter toute la suite

1. Right-click sur le **Test Suite**
2. Sélectionner **Run TestSuite**
3. Voir les résultats dans le **Test Runner**

### 5.3 Voir les résultats

- **Green**: Test réussi ✓
- **Red**: Test échoué ✗
- **Blue**: Exécution en cours

---

## 6. Vérifier les Réponses XML dans SoapUI

### 6.1 Onglet Response

Après exécuter un test:
1. Voir la section **Response**
2. Cliquer sur onglet **XML** ou **Pretty**
3. Le XML s'affiche formaté

### 6.2 Inspecteur XML

1. Right-click sur la réponse
2. **Show Response Inspector**
3. Voir l'arborescence XML interactive

---

## 7. Test Automatisé - Script Groovy

Si vous voulez un test dynamique dans SoapUI:

```groovy
def response = context.response.responseContent

// Vérifier que c'est du XML
assert response.contains("<?xml"), "Response doit être du XML"

// Vérifier la structure
assert response.contains("<compte>"), "Doit contenir <compte>"
assert response.contains("</compte>"), "Doit avoir fermeture </compte>"

// Extraire et vérifier ID
def slurper = new XmlSlurper()
def xml = slurper.parseText(response)
assert xml.id != null, "ID doit exister"

log.info "XML Test réussi!"
```

---

## 8. Exporter les Résultats

### 8.1 Exporter le rapport

1. Après exécution, **File** → **Export Results**
2. Choisir format: **HTML**, **PDF**, ou **XML**
3. Sauvegarder le fichier

### 8.2 Voir le rapport

- Ouvrir le fichier HTML dans un navigateur
- Voir tous les tests avec ✓ ou ✗
- Comparer les résultats

---

## 9. Dépannage Étape 10

### Problème: Réponse XML non formattée

**Solution:**
1. Vérifier l'en-tête Accept: `application/xml`
2. Vérifier que Jersey JAXB est dans pom.xml
3. Redémarrer l'application

### Problème: 406 Not Acceptable

**Cause**: Accept header non supporté

**Solution:**
1. Vérifier que @Produces inclut `MediaType.APPLICATION_XML`
2. Vérifier les en-têtes

### Problème: XML mal formé

**Cause**: Erreur dans sérialisation

**Solution:**
1. Vérifier @XmlRootElement sur la classe
2. Vérifier @XmlElement sur chaque champ
3. Vérifier les dépendances JAXB

---

## 10. Résumé - Test Étape 10

✓ Import project SoapUI
✓ Créer test cases XML
✓ Ajouter assertions XPath
✓ Tester JSON et XML
✓ Exécuter test suite
✓ Voir résultats
✓ Exporter rapport

**Étape 10 testée complètement avec SoapUI!** ✅

