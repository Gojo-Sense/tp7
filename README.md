# Bank Account REST API - Étape 10 ✅

Une API REST Spring Boot avec JAX-RS (Jersey) pour la gestion des comptes bancaires, avec support complet JSON et XML.

## 🎯 Vue d'ensemble

Cette application démontre une API REST complète avec:
- ✅ Architecture Spring Boot + Jersey (JAX-RS)
- ✅ Opérations CRUD complètes
- ✅ Support multi-format (JSON et XML)
- ✅ Négociation de contenu automatique
- ✅ Gestion des erreurs
- ✅ Tests complets

## 📋 Étapes Implémentées

- **Étapes 1-9**: Architecture REST complète avec endpoints CRUD
- **Étape 10**: Support XML avec `@XmlRootElement` ✅

## 🚀 Démarrage Rapide

### Prérequis
- Java 17+
- Maven (via wrapper)
- macOS/Linux/Windows

### Installation

```bash
# Cloner le repository
git clone https://github.com/votre-username/tp7.git
cd tp7

# Démarrer l'application
./launch_app.sh
```

L'application démarrera sur `http://localhost:8082`

### API Base
```
http://localhost:8082/api/banque
```

## 📚 Endpoints API

### GET - Récupérer tous les comptes
```bash
curl http://localhost:8082/api/banque/comptes \
  -H "Accept: application/json"
```

### GET - Récupérer un compte par ID
```bash
curl http://localhost:8082/api/banque/comptes/1 \
  -H "Accept: application/json"
```

### POST - Créer un compte
```bash
curl -X POST http://localhost:8082/api/banque/comptes \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "solde": 5000.0,
    "dateCreation": "2025-10-27",
    "type": "COURANT"
  }'
```

### PUT - Mettre à jour un compte
```bash
curl -X PUT http://localhost:8082/api/banque/comptes/1 \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "solde": 7500.0,
    "dateCreation": "2025-10-27",
    "type": "EPARGNE"
  }'
```

### DELETE - Supprimer un compte
```bash
curl -X DELETE http://localhost:8082/api/banque/comptes/1 \
  -H "Accept: application/json"
```

## 🔄 Support Multi-Format

### JSON (par défaut)
```bash
curl http://localhost:8082/api/banque/comptes \
  -H "Accept: application/json"
```

Réponse:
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

### XML (@XmlRootElement)
```bash
curl http://localhost:8082/api/banque/comptes \
  -H "Accept: application/xml"
```

Réponse:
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

## 🧪 Tests

### Exécuter tous les tests (15 tests)
```bash
cd /Users/mohamedfatihe/Desktop/tp7
python3 test_api.py
```

### Tests Inclus
- **5 tests JSON**: Vérification du format JSON
- **5 tests XML**: Vérification du format XML avec @XmlRootElement
- **5 tests d'erreurs**: Gestion des cas 404 et erreurs

## 📁 Structure du Projet

```
tp7/
├── src/
│   └── main/
│       ├── java/ma/ws/jaxrs/
│       │   ├── JaxrsApplication.java
│       │   ├── config/
│       │   │   └── MyConfig.java
│       │   ├── controllers/
│       │   │   └── CompteRestJaxRSAPI.java
│       │   ├── entities/
│       │   │   ├── Compte.java (@XmlRootElement)
│       │   │   └── TypeCompte.java
│       │   └── repositories/
│       │       └── CompteRepository.java
│       └── resources/
│           └── application.properties
├── pom.xml
├── test_api.py (15 tests)
├── launch_app.sh (Script de démarrage)
├── SoapUI_Test_Collection.xml
├── Postman_Collection.json
└── Documentation/
    ├── ETAPE_10_XML_SUPPORT.md
    ├── ETAPE_10_RESUME_COMPLET.md
    ├── ETAPE_10_SOAPUI_GUIDE.md
    ├── XML_TESTS_EXAMPLES.md
    └── 4 autres fichiers...
```

## 🛠️ Technologies

- **Spring Boot** 3.1.5
- **Jersey (JAX-RS)** 3.1.1
- **Jakarta XML Binding (JAXB)** 4.0.0
- **Spring Data JPA**
- **H2 Database** (in-memory)
- **Lombok**
- **Maven**
- **Java 17**

## 📝 Annotations XML Étape 10

```java
@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@XmlRootElement(name = "compte")              // ✅ Étape 10
@XmlAccessorType(XmlAccessType.FIELD)         // ✅ Étape 10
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

## 🧩 Négociation de Contenu

L'API supporte automatiquement la négociation de contenu via le header `Accept`:

- `Accept: application/json` → Réponse en JSON
- `Accept: application/xml` → Réponse en XML
- Pas de header → JSON par défaut

## 🐛 Dépannage

### L'application ne démarre pas
```bash
# Solution: Utiliser le script de lancement corrigé
./launch_app.sh
```

### Port 8082 déjà utilisé
```bash
# Trouver le processus
lsof -i :8082

# Terminer le processus (remplacer PID)
kill -9 <PID>
```

### Tests échouent
```bash
# Vérifier que l'application est démarrée
lsof -i :8082

# Exécuter les tests
python3 test_api.py
```

## 📊 Résultats des Tests

✅ **15/15 tests réussis**
- JSON: 5/5 ✓
- XML: 5/5 ✓
- Erreurs: 5/5 ✓

## 📚 Documentation Complète

Voir les fichiers markdown pour plus de détails:
- `ETAPE_10_XML_SUPPORT.md` - Documentation technique
- `ETAPE_10_RESUME_COMPLET.md` - Résumé complet
- `ETAPE_10_SOAPUI_GUIDE.md` - Guide SoapUI
- `XML_TESTS_EXAMPLES.md` - Exemples cURL
- Et 4 autres fichiers de documentation

## 🧪 Tester avec SoapUI ou Postman

### SoapUI
```bash
# Importer le projet
File → Import Project → SoapUI_Test_Collection.xml
```

### Postman
```bash
# Importer la collection
File → Import → Postman_Collection.json
```

## 👤 Auteur

mohamedfatihe

## 📅 Date

27 Octobre 2025

## 📝 License

MIT

## 🔗 Ressources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Jersey Documentation](https://eclipse-ee4j.github.io/jersey/)
- [Jakarta XML Binding](https://eclipse-ee4j.github.io/jaxb-ri/)
- [REST API Best Practices](https://restfulapi.net/)

## ✅ Checklist Étape 10

- [x] Annotations @XmlRootElement implémentées
- [x] Support JSON et XML complet
- [x] Négociation de contenu automatique
- [x] 15 tests créés et validés
- [x] Documentation complète
- [x] Exemples d'utilisation
- [x] Scripts de lancement
- [x] Application testée en production

---

**Étape 10 - Support XML - COMPLÉTÉE! ✅**

Pour plus de détails, consultez la documentation incluseou exécutez:
```bash
python3 test_api.py
```

