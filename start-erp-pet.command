#!/bin/bash
set -e

API_NFE_DIR="/Users/reginaldomiranda/Documents/projetos/api_nfe"
ERP_PET_DIR="/Users/reginaldomiranda/Documents/projetos/erp-pet"

echo "=========================================="
echo "  Iniciando api_nfe + ERP Pet"
echo "=========================================="

# 1. Garantir que o Docker está rodando
if ! docker info >/dev/null 2>&1; then
  echo "Docker não está ativo. Abrindo Docker Desktop..."
  open -a Docker
  echo -n "Aguardando Docker iniciar"
  for i in $(seq 1 60); do
    if docker info >/dev/null 2>&1; then
      echo " OK!"
      break
    fi
    echo -n "."
    sleep 2
  done
  if ! docker info >/dev/null 2>&1; then
    echo ""
    echo "ERRO: Docker não iniciou a tempo. Verifique o Docker Desktop."
    read -r -p "Pressione Enter para fechar..."
    exit 1
  fi
fi

# 2. Subir api_nfe
echo ""
echo "[1/2] Subindo api_nfe..."
cd "$API_NFE_DIR"
docker compose up -d

# 3. Subir erp-pet
echo ""
echo "[2/2] Subindo erp-pet..."
cd "$ERP_PET_DIR"
docker compose up -d

# 4. Aguardar serviços responderem
echo ""
echo -n "Aguardando api_nfe (3333)..."
for i in $(seq 1 30); do
  if curl -sf http://localhost:3333/health >/dev/null 2>&1; then
    echo " OK!"
    break
  fi
  echo -n "."
  sleep 2
done

echo -n "Aguardando erp-pet (5220)..."
for i in $(seq 1 45); do
  if curl -s -o /dev/null http://localhost:5220 >/dev/null 2>&1; then
    echo " OK!"
    break
  fi
  echo -n "."
  sleep 2
done

echo ""
echo "Abrindo ERP Pet no navegador (tela de login)..."
open "http://localhost:5220/login"

echo ""
echo "Tudo pronto! api_nfe: http://localhost:3333 | ERP Pet: http://localhost:5220/login"
read -r -p "Pressione Enter para fechar esta janela..."
