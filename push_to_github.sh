#!/bin/bash

# Script pour pousser le projet vers GitHub
# Usage: ./push_to_github.sh <github-url>

cd /Users/mohamedfatihe/Desktop/tp7

echo "📦 Initialisation du repository Git..."
echo "========================================"

# Vérifier si Git est installé
if ! command -v git &> /dev/null; then
    echo "✗ Git n'est pas installé!"
    exit 1
fi

echo "✓ Git est installé"

# Vérifier si .git existe déjà
if [ -d ".git" ]; then
    echo "✓ Repository Git existe déjà"
else
    echo "📍 Initialisation du repository..."
    git init
    git config user.name "mohamedfatihe"
    git config user.email "mohamedfatihe@example.com"
    echo "✓ Repository initialisé"
fi

# Ajouter tous les fichiers
echo ""
echo "📍 Ajout des fichiers..."
git add -A

# Vérifier le statut
echo ""
echo "📊 Statut du repository:"
git status

# Créer le commit
echo ""
echo "📝 Création du commit..."
git commit -m "Étape 10 - Support XML @XmlRootElement - Application Bank Account API

- Annotations @XmlRootElement et @XmlElement pour sérialisation XML
- Support JSON et XML avec négociation de contenu
- 15 tests complets (JSON + XML + Erreurs)
- Documentation exhaustive (8 fichiers)
- Application lancée avec succès sur port 8082
- Tous les endpoints CRUD testés et validés"

if [ $? -eq 0 ]; then
    echo "✓ Commit créé avec succès"
else
    echo "✗ Erreur lors du commit"
    exit 1
fi

# Ajouter le remote GitHub
echo ""
echo "📍 Configuration du remote GitHub..."

# Vérifier si un remote existe déjà
if git remote | grep -q origin; then
    echo "✓ Remote origin existe déjà"
    REMOTE_URL=$(git remote get-url origin)
    echo "URL actuelle: $REMOTE_URL"
else
    echo "✗ Aucun remote configuré"
    echo ""
    echo "Pour ajouter le remote GitHub, utilisez:"
    echo "  git remote add origin https://github.com/VOTRE_USERNAME/tp7.git"
    echo "  git branch -M main"
    echo "  git push -u origin main"
    exit 1
fi

# Pousser vers GitHub
echo ""
echo "🚀 Envoi vers GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Succès! Le projet a été poussé vers GitHub"
    echo ""
    echo "📊 Informations du repository:"
    git log --oneline -5
    echo ""
    echo "🔗 Repository:"
    git remote get-url origin
else
    echo "✗ Erreur lors de l'envoi vers GitHub"
    echo ""
    echo "Essai avec 'main' comme branche:"
    git push -u origin main

    if [ $? -ne 0 ]; then
        echo ""
        echo "Essai avec 'master':"
        git push -u origin master
    fi
fi

echo ""
echo "Terminé!"

