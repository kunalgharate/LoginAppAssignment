#!/bin/bash

# Simple build script for Tutedude Login Application
echo "Building Tutedude Login Application..."

# Create necessary directories
mkdir -p target/classes
mkdir -p target/LoginAppAssignment/WEB-INF/classes

# Compile Java files (if javac is available)
if command -v javac &> /dev/null; then
    echo "Compiling Java servlets..."
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar:." -d target/classes src/main/java/com/tutedude/servlet/*.java
    echo "Java compilation completed."
else
    echo "javac not found. Please compile using your IDE or install JDK."
fi

# Copy web resources
echo "Copying web resources..."
cp -r src/main/webapp/* target/LoginAppAssignment/
cp -r target/classes/* target/LoginAppAssignment/WEB-INF/classes/ 2>/dev/null || true

# Create WAR file (if jar is available)
if command -v jar &> /dev/null; then
    echo "Creating WAR file..."
    cd target/LoginAppAssignment
    jar -cvf ../tutedude-login-app.war *
    cd ../..
    echo "WAR file created: target/tutedude-login-app.war"
else
    echo "jar command not found. WAR file not created."
fi

echo "Build process completed!"
echo ""
echo "To deploy:"
echo "1. Copy target/tutedude-login-app.war to your Tomcat webapps directory"
echo "2. Start Tomcat"
echo "3. Access http://localhost:8080/tutedude-login-app"
