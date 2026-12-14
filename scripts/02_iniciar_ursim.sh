#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$REPO_DIR"
mkdir -p "$REPO_DIR/programs"

if ! command -v docker >/dev/null 2>&1; then
  echo "[ERROR] Docker no esta instalado o no esta en el PATH."
  echo "En Windows + WSL2, asegurate de tener Docker Desktop abierto con integracion WSL2 activa."
  exit 1
fi

if ! docker info >/dev/null 2>&1; then
  echo "[ERROR] El daemon de Docker no responde."
  echo "Abre Docker Desktop en Windows (o inicia el servicio docker en Linux) y vuelve a intentar."
  exit 1
fi

echo "============================================================"
echo " Iniciando simulador URSim (Universal Robots UR3e)"
echo " Carpeta de programas montada: $REPO_DIR/programs -> /ursim/programs"
echo "============================================================"

if docker compose version >/dev/null 2>&1; then
  docker compose up -d
else
  docker-compose up -d
fi

echo ""
echo "[OK] Contenedor ursim_ur3e iniciado."
echo "  - Teach Pendant (PolyScope) en navegador: http://localhost:6080/vnc.html"
echo "  - Dashboard Server: 127.0.0.1:29999 | RTDE: 127.0.0.1:30004"
echo ""
echo "Pasos siguientes en PolyScope (http://localhost:6080/vnc.html):"
echo "  1. Encender el robot: boton rojo inferior izquierdo -> ON -> START"
echo "  2. Cargar un programa: Program -> Open -> seleccionar archivo .urp en /ursim/programs"
echo ""
echo "Para detener el simulador cuando termines:"
echo "  docker compose down"
