#!/bin/bash

set -e

# ======================================
# CONFIGURATION
# ======================================

PROJECT_NAME="gestionmed"
WAR_NAME="${PROJECT_NAME}.war"
TOMCAT_HOME="/media/Data/tomcat"

FRAMEWORK_JAR="lib/sprint-mvc.jar"
FRAMEWORK_GROUP="com.core"
FRAMEWORK_ARTIFACT="sprint-mvc"
FRAMEWORK_VERSION="0.0.1-SNAPSHOT"

echo "======================================"
echo " Build + Deploy Spring MVC Project"
echo "======================================"

# ======================================
# INSTALL FRAMEWORK
# ======================================

echo "[0/4] Installation du framework..."

if [ ! -f "$FRAMEWORK_JAR" ]; then
    echo "❌ Framework introuvable : $FRAMEWORK_JAR"
    exit 1
fi

mvn install:install-file \
    -Dfile="$FRAMEWORK_JAR" \
    -DgroupId="$FRAMEWORK_GROUP" \
    -DartifactId="$FRAMEWORK_ARTIFACT" \
    -Dversion="$FRAMEWORK_VERSION" \
    -Dpackaging=jar

# ======================================
# BUILD
# ======================================

echo "[1/4] Nettoyage..."
mvn clean

echo "[2/4] Compilation..."
mvn package

WAR_PATH="target/$WAR_NAME"

if [ ! -f "$WAR_PATH" ]; then
    echo "❌ WAR introuvable : $WAR_PATH"
    exit 1
fi

echo "✔ WAR généré : $WAR_PATH"

echo "Contenu du WAR :"
jar tf "$WAR_PATH" | grep "WEB-INF/lib/sprint"

# ======================================
# DEPLOY
# ======================================

echo "[3/4] Arrêt de Tomcat..."
"$TOMCAT_HOME/bin/shutdown.sh" || true

rm -f "$TOMCAT_HOME/webapps/$WAR_NAME"
rm -rf "$TOMCAT_HOME/webapps/$PROJECT_NAME"

echo "[4/4] Déploiement..."

cp "$WAR_PATH" "$TOMCAT_HOME/webapps/"

echo "Démarrage de Tomcat..."
"$TOMCAT_HOME/bin/startup.sh"

echo ""
echo "======================================"
echo "Déploiement terminé"
echo "Application : http://localhost:8080/$PROJECT_NAME"
echo "======================================"
