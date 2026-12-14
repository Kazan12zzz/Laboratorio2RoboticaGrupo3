#!/usr/bin/env bash
set -euo pipefail

echo "============================================================"
echo " Instalando driver ROS 2 Jazzy para Universal Robots (UR3e)"
echo "============================================================"

if [ ! -f /opt/ros/jazzy/setup.bash ]; then
  echo "[ERROR] No se encontro ROS 2 Jazzy en /opt/ros/jazzy/setup.bash"
  exit 1
fi

sudo apt update
sudo apt install -y \
  ros-jazzy-ur \
  ros-jazzy-ur-robot-driver \
  ros-jazzy-ur-client-library

echo ""
echo "[OK] Paquetes instalados. Verificando:"
set +u
source /opt/ros/jazzy/setup.bash
set -u
ros2 pkg list | grep -E "^ur_" || true
echo ""
echo "Listo. Ahora puedes iniciar URSim con ./scripts/02_iniciar_ursim.sh"
