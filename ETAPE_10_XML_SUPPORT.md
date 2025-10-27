# Étape 10 - Support XML avec @XmlRootElement

## Vue d'ensemble

Cette étape ajoute le support complet pour la sérialisation en XML de la classe `Compte` en utilisant l'annotation `@XmlRootElement`. Cela permet aux clients de recevoir les données en format XML lorsqu'ils le demandent via l'en-tête `Accept: application/xml`.

## Annotations XML dans la classe Compte

### `@XmlRootElement(name = "compte")`
- **Objectif**: Marque cette classe comme élément racine d'un document XML
- **Paramètre `name`**: Définit le nom de l'élément racine XML
- **Effet**: Permet à JAXB de sérialiser/désérialiser l'objet en XML

### `@XmlAccessorType(XmlAccessType.FIELD)`
- **Objectif**: Indique que les champs (fields) doivent être sérialisés en XML
- **Alternative**: `XmlAccessType.PROPERTY` pour les getters/setters

### `@XmlElement(name = "...")`
- **Objectif**: Personnalise le nom de chaque élément XML
- **Paramètre `required`**: Indique si l'élément est obligatoire

### `@XmlSchemaType(name = "date")`
- **Objectif**: Définit le type de schéma XML pour les dates
- **Utilisation**: Avec `@Temporal(TemporalType.DATE)`

## Classe Compte actuelle

```java
package ma.ws.jaxrs.entities;

import jakarta.persistence.*;
import jakarta.xml.bind.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@XmlRootElement(name = "compte")
@XmlAccessorType(XmlAccessType.FIELD)
public class Compte {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @XmlElement(name = "id")
    private Long id;

    @XmlElement(name = "solde", required = true)
    private double solde;

    @Temporal(TemporalType.DATE)
    @XmlElement(name = "dateCreation")
    @XmlSchemaType(name = "date")
    private Date dateCreation;

    @Enumerated(EnumType.ORDINAL)
    @XmlElement(name = "type")
    private TypeCompte type;
}
```

## Format de réponse XML

### Exemple d'un compte en XML

```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

### Liste de comptes en XML

```xml
<?xml version="1.0" encoding="UTF-8"?>
<comptes>
    <compte>
        <id>1</id>
        <solde>5000.0</solde>
        <dateCreation>2025-10-27</dateCreation>
        <type>COURANT</type>
    </compte>
    <compte>
        <id>2</id>
        <solde>10000.0</solde>
        <dateCreation>2025-10-26</dateCreation>
        <type>EPARGNE</type>
    </compte>
</comptes>
```

## Tester le support XML

### Avec cURL

#### 1. Récupérer tous les comptes en XML
```bash
curl -X GET "http://localhost:8082/api/banque/comptes" \
  -H "Accept: application/xml"
```

#### 2. Récupérer un compte spécifique en XML
```bash
curl -X GET "http://localhost:8082/api/banque/comptes/1" \
  -H "Accept: application/xml"
```

#### 3. Créer un compte avec réponse XML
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

#### 4. Mettre à jour un compte avec réponse XML
```bash
curl -X PUT "http://localhost:8082/api/banque/comptes/1" \
  -H "Content-Type: application/json" \
  -H "Accept: application/xml" \
  -d '{
    "solde": 7500.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }'
```

### Avec Postman

1. **Créer une nouvelle requête GET**
   - URL: `http://localhost:8082/api/banque/comptes`
   - Headers: 
     - `Accept: application/xml`

2. **Visualiser la réponse XML**
   - Cliquez sur l'onglet "XML" ou "Pretty"
   - La réponse s'affiche formatée

3. **Tester la création avec XML**
   - Méthode: POST
   - URL: `http://localhost:8082/api/banque/comptes`
   - Headers:
     - `Content-Type: application/json`
     - `Accept: application/xml`
   - Body (JSON):
     ```json
     {
       "solde": 5000.0,
       "dateCreation": "2025-10-27",
       "type": "COURANT"
     }
     ```

### Avec SoapUI

1. **Importer le projet** `SoapUI_Test_Collection.xml`
2. **Modifier les en-têtes** pour Accept: `application/xml`
3. **Exécuter les requêtes** pour voir les réponses XML

## Avantages du support XML

✓ **Interopérabilité**: Compatible avec les anciens systèmes SOAP/XML
✓ **Flexibilité**: Les clients peuvent choisir JSON ou XML
✓ **Content Negotiation**: Sélection automatique selon `Accept` header
✓ **Intégration**: Facile d'intégrer avec d'autres services
✓ **Parsing**: Support natif avec JAXB et marshallers XML

## Négociation de contenu

La classe `CompteRestJaxRSAPI` supporte la négociation de contenu:

```java
@Produces({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
@Consumes({MediaType.APPLICATION_JSON, MediaType.APPLICATION_XML})
```

Cela signifie:
- **@Produces**: Le serveur peut envoyer du JSON ou XML selon le header `Accept`
- **@Consumes**: Le serveur accepte du JSON ou XML selon le header `Content-Type`

## Configuration Jersey/JAX-RS

Les dépendances nécessaires sont déjà configurées dans `pom.xml`:

```xml
<!-- JAXB API -->
<dependency>
    <groupId>jakarta.xml.bind</groupId>
    <artifactId>jakarta.xml.bind-api</artifactId>
    <version>4.0.0</version>
</dependency>

<!-- JAXB Implementation -->
<dependency>
    <groupId>org.glassfish.jaxb</groupId>
    <artifactId>jaxb-runtime</artifactId>
    <version>4.0.2</version>
</dependency>

<!-- Jersey Media JAXB Module -->
<dependency>
    <groupId>org.glassfish.jersey.media</groupId>
    <artifactId>jersey-media-jaxb</artifactId>
    <version>3.1.1</version>
</dependency>
```

## Tests fournis

Le script `test_api.py` inclut 15 tests complets:

### Section 1: Tests JSON (5 tests)
- GET tous les comptes (JSON)
- POST créer compte (JSON)
- POST créer deuxième compte (JSON)
- GET tous les comptes après création (JSON)
- GET compte par ID (JSON)

### Section 2: Tests XML (5 tests)
- GET tous les comptes (XML)
- GET compte par ID (XML)
- POST créer avec réponse XML
- PUT mettre à jour avec réponse XML
- Vérifier le format XML

### Section 3: Tests de gestion d'erreurs (5 tests)
- DELETE compte (JSON)
- Vérifier la suppression (404 en JSON)
- GET compte inexistant (404 en JSON)
- GET compte inexistant (404 en XML)
- Gestion des erreurs

## Exécution des tests

```bash
cd /Users/mohamedfatihe/Desktop/tp7

# Démarrer l'application Spring Boot
sh mvnw spring-boot:run

# Dans un autre terminal, exécuter les tests
python3 test_api.py
```

## Résultats attendus

### Réponse JSON
```json
{
  "id": 1,
  "solde": 5000.0,
  "dateCreation": "2025-10-27",
  "type": "COURANT"
}
```

### Réponse XML
```xml
<?xml version="1.0" encoding="UTF-8"?>
<compte>
    <id>1</id>
    <solde>5000.0</solde>
    <dateCreation>2025-10-27</dateCreation>
    <type>COURANT</type>
</compte>
```

## Sommaire des annotations XML utilisées

| Annotation | Localisation | Objectif |
|-----------|--------------|----------|
| `@XmlRootElement` | Classe | Élément racine XML |
| `@XmlAccessorType` | Classe | Accès aux champs/propriétés |
| `@XmlElement` | Champ | Nom de l'élément XML |
| `@XmlSchemaType` | Champ (Dates) | Type de schéma XML |
| `@Temporal` | Champ (Dates) | Format temporel |
| `@Enumerated` | Champ (Enum) | Sérialisation enum |

## Conclusion

L'API REST supporte maintenant complètement:
- ✓ Format JSON
- ✓ Format XML
- ✓ Négociation de contenu automatique
- ✓ Sérialisation/Désérialisation JAXB
- ✓ Compatibilité SOAP/REST

L'annotation `@XmlRootElement` est la clé pour activer le support XML dans Jersey/JAX-RS!

