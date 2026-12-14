#!/usr/bin/env bash
set -euo pipefail

ROBOT_IP="${1:-127.0.0.1}"

if [ ! -f /opt/ros/jazzy/setup.bash ]; then
  echo "[ERROR] No se encontro ROS 2 Jazzy en /opt/ros/jazzy/setup.bash"
  exit 1
fi

set +u
source /opt/ros/jazzy/setup.bash
set -u

if ! ros2 pkg prefix ur_robot_driver >/dev/null 2>&1; then
  echo "[ERROR] El paquete ur_robot_driver no esta instalado."
  echo "Ejecuta primero: ./scripts/01_instalar_dependencias.sh"
  exit 1
fi

echo "Comprobando conexion con URSim en $ROBOT_IP:30004 (RTDE)..."
if ! timeout 2 bash -c "exec 3<>/dev/tcp/${ROBOT_IP}/30004" 2>/dev/null; then
  echo "[AVISO] No se pudo conectar a ${ROBOT_IP}:30004."
  echo "Asegurate de que URSim este corriendo (./scripts/02_iniciar_ursim.sh) y que PolyScope haya terminado de cargar."
  exit 1
fi

echo "============================================================"
echo " Lanzando ur_robot_driver + RViz2 para UR3e (IP: $ROBOT_IP)"
echo "============================================================"

exec ros2 launch ur_robot_driver ur_control.launch.py \
  ur_type:=ur3e \
  robot_ip:="$ROBOT_IP" \
  launch_rviz:=true
