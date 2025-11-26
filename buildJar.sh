#!/bin/bash
java -version

SRC_DIR="src"
BUILD_DIR="build/classes"
LIB_DIR="WebContent/WEB-INF/lib"
JAR_NAME="myApp.jar"

# Detect Windows or Linux classpath separator
if [[ "$OS" == "Windows_NT" ]]; then
  SEP=";"
else
  SEP=":"
fi

# Clean & recreate build directory
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Build CLASSPATH from all JARs in WEB-INF/lib
CLASSPATH="."
for jar in "$LIB_DIR"/*.jar; do
  CLASSPATH="${CLASSPATH}${SEP}${jar}"
done

echo "Using classpath:"
echo "$CLASSPATH"

echo "Compiling Java files..."
javac -cp "$CLASSPATH" -d "$BUILD_DIR" $(find "$SRC_DIR" -name "*.java")

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "Compilation successful."

echo "Creating JAR file..."
jar cvf "$JAR_NAME" -C "$BUILD_DIR" .

echo "JAR created: $JAR_NAME"
