#!/bin/bash

# Script pour démarrer l'application Spring Boot
# Alternative si mvnw ne fonctionne pas

cd /Users/mohamedfatihe/Desktop/tp7

echo "🚀 Démarrage de l'application Bank Account API..."
echo "================================================"

# Vérifier si Maven est installé localement
if [ -d ".mvn" ]; then
    echo "✓ Répertoire .mvn trouvé"
fi

# Vérifier si Java est installé
if ! command -v java &> /dev/null; then
    echo "✗ Java n'est pas trouvé!"
    exit 1
fi

echo "✓ Java trouvé: $(java -version 2>&1 | head -1)"

# Essayer plusieurs approches

# Approche 1: Utiliser mvnw avec arguments appropriés
echo ""
echo "📍 Tentative 1: Utiliser Maven Wrapper..."
if [ -f "pom.xml" ]; then
    # Essayer d'utiliser java directement avec le classpath Maven
    ./mvnw -e org.springframework.boot:spring-boot-maven-plugin:run -q 2>/dev/null &
    MAVEN_PID=$!
    sleep 20
    if kill -0 $MAVEN_PID 2>/dev/null; then
        echo "✓ Application démarrée (PID: $MAVEN_PID)"
        wait $MAVEN_PID
        exit 0
    fi
fi

# Approche 2: Compiler d'abord, puis exécuter
echo ""
echo "📍 Tentative 2: Compiler et exécuter avec Java..."
if [ -f "pom.xml" ]; then
    echo "Compilation du projet..."

    # Utiliser Java pour exécuter Maven
    java -cp "$(pwd)/.mvn/wrapper/*" org.apache.maven.wrapper.MavenWrapperMain clean package -DskipTests 2>&1 | grep -v "^\[" | head -20

    if [ -f "target/jaxrs-0.0.1-SNAPSHOT.jar" ]; then
        echo "✓ JAR compilé trouvé!"
        echo ""
        echo "🚀 Démarrage de l'application..."
        java -jar target/jaxrs-0.0.1-SNAPSHOT.jar
        exit 0
    fi
fi

# Approche 3: Chercher tous les JAR
echo ""
echo "📍 Tentative 3: Chercher les JAR compilés..."
if ls target/*.jar 1> /dev/null 2>&1; then
    JAR_FILE=$(ls target/*.jar | head -1)
    echo "✓ JAR trouvé: $JAR_FILE"
    echo "🚀 Démarrage..."
    java -jar "$JAR_FILE"
    exit 0
fi

echo "✗ Impossible de démarrer l'application"
echo "Assurez-vous que le projet est compilé."
exit 1

