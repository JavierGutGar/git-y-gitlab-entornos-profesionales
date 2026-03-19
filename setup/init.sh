#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

COMPOSE_FILE=".devcontainer/docker-compose.yml"
GITLAB_URL="http://localhost:8080"
GITLAB_PASSWORD="Formacion2024!"
MAX_WAIT=300

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Git y GitLab - Iniciando entorno${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

if ! command -v docker &> /dev/null; then
    echo -e "${RED}Error: Docker no está instalado.${NC}"
    exit 1
fi

echo -e "${YELLOW}[1/3] Arrancando GitLab CE...${NC}"
docker compose -f "$COMPOSE_FILE" up -d gitlab 2>/dev/null || \
    docker-compose -f "$COMPOSE_FILE" up -d gitlab

echo -e "${YELLOW}[2/3] Esperando a que GitLab esté listo (puede tardar 2-5 min)...${NC}"
elapsed=0
while [ $elapsed -lt $MAX_WAIT ]; do
    status=$(curl -s -o /dev/null -w "%{http_code}" "$GITLAB_URL/-/readiness" 2>/dev/null || echo "000")
    if [ "$status" = "200" ]; then
        break
    fi
    echo -n "."
    sleep 5
    elapsed=$((elapsed + 5))
done
echo ""

if [ $elapsed -ge $MAX_WAIT ]; then
    echo -e "${RED}GitLab no respondió en ${MAX_WAIT}s. Revisa los logs:${NC}"
    echo "  docker compose -f $COMPOSE_FILE logs gitlab"
    exit 1
fi

sleep 5

echo -e "${YELLOW}[3/3] Configurando Git local...${NC}"
git config --global user.name "Alumno"
git config --global user.email "alumno@formacion.local"
git config --global init.defaultBranch main

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  ¡GitLab está listo!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "  URL:        ${YELLOW}${GITLAB_URL}${NC}"
echo -e "  Usuario:    ${YELLOW}root${NC}"
echo -e "  Contraseña: ${YELLOW}${GITLAB_PASSWORD}${NC}"
echo ""
echo -e "  En Codespaces: abre la pestaña ${YELLOW}Ports${NC} y haz clic"
echo -e "  en el icono del globo junto al puerto ${YELLOW}8080${NC}."
echo ""
echo -e "${GREEN}========================================${NC}"
