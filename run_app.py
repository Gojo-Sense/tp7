#!/usr/bin/env python3

import subprocess
import sys
import time
import os
import glob

os.chdir('/Users/mohamedfatihe/Desktop/tp7')

print("🚀 Démarrage de l'application Bank Account API...")
print("=" * 60)

# Vérifier Java
try:
    result = subprocess.run(['java', '-version'], capture_output=True, text=True, timeout=5)
    java_version = result.stderr.split('\n')[0]
    print(f"✓ Java trouvé: {java_version}")
except:
    print("✗ Java n'est pas trouvé!")
    sys.exit(1)

# Étape 1: Chercher un JAR existant
print("\n📍 Cherche un JAR compiled...")
jar_files = glob.glob('target/**/*.jar', recursive=True)
if jar_files:
    jar_file = jar_files[0]
    print(f"✓ JAR trouvé: {jar_file}")
    print(f"\n🚀 Démarrage avec: java -jar {jar_file}")
    print("=" * 60)
    subprocess.run(['java', '-jar', jar_file])
    sys.exit(0)

# Étape 2: Essayer de compiler avec mvnw
print("✗ Pas de JAR trouvé. Tentative de compilation...")
print("\n📍 Essai 1: Compiler avec le wrapper Maven...")

try:
    # Chercher l'exécutable Java pour Maven
    result = subprocess.run(
        ['find', '.mvn/wrapper', '-name', '*.jar', '-type', 'f'],
        capture_output=True,
        text=True,
        timeout=5
    )

    if result.stdout.strip():
        maven_jar = result.stdout.strip().split('\n')[0]
        print(f"✓ JAR Maven trouvé: {maven_jar}")

        # Essayer de compiler
        print("Compilation du projet...")
        cmd = [
            'java',
            '-cp', f"{os.getcwd()}/.mvn/wrapper/*",
            'org.apache.maven.wrapper.MavenWrapperMain',
            'package',
            '-DskipTests',
            '-q'
        ]

        result = subprocess.run(cmd, capture_output=True, text=True, timeout=120)

        if result.returncode == 0:
            print("✓ Compilation réussie!")

            # Chercher le JAR compilé
            jar_files = glob.glob('target/**/*.jar', recursive=True)
            if jar_files:
                jar_file = jar_files[0]
                print(f"✓ JAR trouvé: {jar_file}")
                print(f"\n🚀 Démarrage avec: java -jar {jar_file}")
                print("=" * 60)
                subprocess.run(['java', '-jar', jar_file])
                sys.exit(0)
        else:
            print("✗ Compilation échouée")
            print(result.stderr[:500] if result.stderr else result.stdout[:500])
except Exception as e:
    print(f"✗ Erreur: {e}")

# Étape 3: Essayer avec les classes compilées directement
print("\n📍 Essai 2: Chercher les classes compilées...")

if os.path.exists('target/classes'):
    print("✓ Répertoire target/classes trouvé")

    # Chercher les dépendances
    lib_dirs = []
    for root, dirs, files in os.walk('target'):
        if root.endswith('lib'):
            lib_dirs.append(root)
            break

    if lib_dirs:
        lib_dir = lib_dirs[0]
        print(f"✓ Répertoire lib trouvé: {lib_dir}")

        # Construire le classpath
        jars = glob.glob(f'{lib_dir}/*.jar')
        classpath = 'target/classes:' + ':'.join(jars)

        print(f"Nombre de dépendances: {len(jars)}")
        print("\n🚀 Démarrage avec: java -cp <classpath> ma.ws.jaxrs.JaxrsApplication")
        print("=" * 60)

        try:
            subprocess.run([
                'java',
                '-cp', classpath,
                'ma.ws.jaxrs.JaxrsApplication'
            ], timeout=300)
        except KeyboardInterrupt:
            print("\n✓ Application arrêtée")
        except Exception as e:
            print(f"✗ Erreur: {e}")
    else:
        print("✗ Répertoire lib non trouvé")
        print("Les dépendances n'ont pas été téléchargées.")
        print("\nVeuillez exécuter manuellement:")
        print("  cd /Users/mohamedfatihe/Desktop/tp7")
        print("  ./mvnw dependency:resolve package -DskipTests")
else:
    print("✗ Répertoire target/classes non trouvé")
    print("Le projet n'a pas été compilé.")

sys.exit(1)

