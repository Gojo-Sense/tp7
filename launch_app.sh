#!/bin/bash

# Fix pour le problème Maven wrapper sur macOS
# Ce script télécharge les dépendances et lance l'application

cd /Users/mohamedfatihe/Desktop/tp7

echo "🔧 Configuration de l'environnement Maven..."
echo "============================================="

# Exporter les variables d'environnement nécessaires
export JAVA_HOME=$(/usr/libexec/java_home -v 21 2>/dev/null || which java | xargs -I {} dirname {} | xargs dirname)
export MAVEN_CMD_LINE_ARGS=""
export MAVEN_SKIP_RC="true"

echo "JAVA_HOME: $JAVA_HOME"

# Créer un script temporaire Maven
cat > /tmp/mvn_wrapper.sh << 'EOF'
#!/bin/bash
cd /Users/mohamedfatihe/Desktop/tp7

# Variables nécessaires pour Maven
export MAVEN_PROJECTBASEDIR=/Users/mohamedfatihe/Desktop/tp7
export MAVEN_HOME=/Users/mohamedfatihe/Desktop/tp7/.mvn/wrapper
export MAVEN_JAR=/Users/mohamedfatihe/Desktop/tp7/.mvn/wrapper/maven-wrapper.jar

# Exécuter Maven avec les propriétés système nécessaires
java \
  -classpath "$MAVEN_JAR" \
  -Dmaven.multiModuleProjectDirectory=/Users/mohamedfatihe/Desktop/tp7 \
  -Dbasedir=/Users/mohamedfatihe/Desktop/tp7 \
  org.apache.maven.wrapper.MavenWrapperMain \
  "$@"
EOF

chmod +x /tmp/mvn_wrapper.sh

echo ""
echo "📍 Téléchargement des dépendances..."
/tmp/mvn_wrapper.sh dependency:resolve -q

echo "📍 Compilation du projet..."
/tmp/mvn_wrapper.sh package -DskipTests -q

echo ""
if ls target/*.jar 1> /dev/null 2>&1; then
    JAR_FILE=$(ls target/*.jar | head -1)
    echo "✅ Compilation réussie!"
    echo "JAR: $JAR_FILE"
    echo ""
    echo "🚀 Démarrage de l'application..."
    echo "URL: http://localhost:8082"
    echo "API: http://localhost:8082/api/banque"
    echo ""
    echo "Appuyez sur Ctrl+C pour arrêter"
    echo "============================================="
    echo ""
    java -jar "$JAR_FILE"
else
    echo "✗ La compilation n'a pas créé de JAR"
    echo ""
    echo "Essai alternatif: chercher les classes compilées..."

    # Essayer avec les classes compilées
    if [ -d "target/classes" ]; then
        echo "Classes compilées trouvées."
        echo ""
        echo "🚀 Tentative de démarrage direct..."
        /tmp/mvn_wrapper.sh spring-boot:run
    else
        echo "✗ Pas de classes compilées trouvées"
        exit 1
    fi
fi

