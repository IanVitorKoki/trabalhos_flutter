#!/usr/bin/env bash
# Rode este script na raiz do projeto para criar o zip de entrega
ZIP_NAME="flutter_telas_Ian_Batista.zip"
PROJECT_DIR="flutter_quickorder"

if [ -d "$PROJECT_DIR" ]; then
  rm -f "$ZIP_NAME"
  zip -r "$ZIP_NAME" "$PROJECT_DIR"
  echo "Zip gerado: $ZIP_NAME"
else
  echo "Diretório $PROJECT_DIR não encontrado. Renomeie a pasta do projeto para 'flutter_quickorder' e rode novamente."
fi
