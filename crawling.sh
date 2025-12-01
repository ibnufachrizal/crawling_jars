#!/bin/bash

# Base URL dari JNLP
BASE_URL="https://target.com/" // change BASE_URL

# Folder output
OUT_DIR="spot_jars"
mkdir -p "$OUT_DIR"

# Daftar JAR dari JNLP
JARS=(
  "spot.jar"
  "jasperreports-5.0.1.jar"
  "iText-2.1.7.js2.jar"
  "JTattoo.jar"
  "fncharts.jar"
  "log4j-1.2.15.jar"
  "swingx-core-1.6.2.jar"
  "commons-beanutils-1.8.2.jar"
  "commons-collections-3.2.1.jar"
  "commons-digester-2.1.jar"
  "commons-logging-1.1.jar"
)

echo "Downloading JAR files from $BASE_URL ..."

for jar in "${JARS[@]}"; do
  echo "Downloading $jar ..."
  wget -q --show-progress "${BASE_URL}${jar}" -P "$OUT_DIR"
done

echo "Done! Files saved in $OUT_DIR/"
