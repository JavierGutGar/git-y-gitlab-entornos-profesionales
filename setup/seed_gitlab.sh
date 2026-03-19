#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

GITLAB_URL="http://localhost:8080"
GITLAB_TOKEN=""
GITLAB_PASSWORD="Formacion2024!"

echo -e "${YELLOW}Obteniendo token de acceso personal...${NC}"

GITLAB_TOKEN=$(curl -s --request POST "${GITLAB_URL}/oauth/token" \
  --header "Content-Type: application/json" \
  --data "{
    \"grant_type\": \"password\",
    \"username\": \"root\",
    \"password\": \"${GITLAB_PASSWORD}\"
  }" | python3 -c "import sys, json; print(json.load(sys.stdin).get('access_token', ''))" 2>/dev/null || echo "")

if [ -z "$GITLAB_TOKEN" ]; then
    echo -e "${YELLOW}Creando token via API de sesión...${NC}"
    GITLAB_TOKEN=$(curl -s "${GITLAB_URL}/api/v4/session" \
        --data "login=root&password=${GITLAB_PASSWORD}" 2>/dev/null | \
        python3 -c "import sys, json; print(json.load(sys.stdin).get('private_token', ''))" 2>/dev/null || echo "")
fi

if [ -z "$GITLAB_TOKEN" ]; then
    echo "No se pudo obtener token automáticamente."
    echo "Crea un token manualmente en: ${GITLAB_URL}/-/user_settings/personal_access_tokens"
    echo "Scopes: api, read_user, read_repository, write_repository"
    read -rp "Pega el token aquí: " GITLAB_TOKEN
fi

echo -e "${YELLOW}Creando grupo 'formacion'...${NC}"
curl -s --request POST "${GITLAB_URL}/api/v4/groups" \
  --header "Authorization: Bearer ${GITLAB_TOKEN}" \
  --header "Content-Type: application/json" \
  --data '{
    "name": "Formación",
    "path": "formacion",
    "visibility": "public"
  }' > /dev/null 2>&1 || true

echo -e "${YELLOW}Creando proyecto 'mi-aplicacion' en el grupo...${NC}"
curl -s --request POST "${GITLAB_URL}/api/v4/projects" \
  --header "Authorization: Bearer ${GITLAB_TOKEN}" \
  --header "Content-Type: application/json" \
  --data '{
    "name": "mi-aplicacion",
    "namespace_id": 2,
    "visibility": "public",
    "initialize_with_readme": true
  }' > /dev/null 2>&1 || true

echo -e "${YELLOW}Creando proyecto 'webapp-equipo' en el grupo...${NC}"
curl -s --request POST "${GITLAB_URL}/api/v4/projects" \
  --header "Authorization: Bearer ${GITLAB_TOKEN}" \
  --header "Content-Type: application/json" \
  --data '{
    "name": "webapp-equipo",
    "namespace_id": 2,
    "visibility": "public",
    "initialize_with_readme": true
  }' > /dev/null 2>&1 || true

echo ""
echo -e "${GREEN}Datos de ejemplo creados correctamente.${NC}"
echo -e "  Grupo:     ${YELLOW}formacion${NC}"
echo -e "  Proyectos: ${YELLOW}mi-aplicacion, webapp-equipo${NC}"
