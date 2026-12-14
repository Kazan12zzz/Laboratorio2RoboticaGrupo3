# Laboratorio N°2 — Actividad 2: Universal Robots UR3e (ROS 2 + RViz2)

Entorno de simulación del manipulador **UR3e** mediante **URSim** en Docker, conectado con **ROS 2 Jazzy** (`ur_robot_driver`) y visualizado en tiempo real en **RViz2**, junto con los programas `.urp` creados en el Teach Pendant virtual (**PolyScope**).

**Integrantes (Grupo 3):**
- Joaquín Cornejo
- Francisco Quinteros
- Rodrigo Troncoso
- Sander Valle

## Estructura del repositorio

- `docker-compose.yml`: levanta URSim para UR3e montando `./programs` en `/ursim/programs` (PolyScope en `http://localhost:6080/vnc.html`, RTDE en `:30004`).
- `programs/`: programas `.urp` creados para PolyScope (`p3_movej.urp`, `p4_movel.urp`, `comparativa.urp`, `p6_velocidad_lenta.urp`, `p6_velocidad_rapida.urp`).
- `scripts/`: scripts Bash para instalar el driver de Universal Robots (`01_instalar_dependencias.sh`), levantar URSim (`02_iniciar_ursim.sh`) y lanzar `ur_robot_driver` + RViz2 (`03_lanzar_ros2_rviz.sh`).

## Requisitos

- Ubuntu 24.04 (nativo o WSL2) con ROS 2 Jazzy.
- Docker y Docker Compose activos (en Windows + WSL2, Docker Desktop con integración WSL2 activada).
- Si es la primera vez en el equipo, instalar el driver oficial de Universal Robots:
  ```bash
  ./scripts/01_instalar_dependencias.sh
  ```

## Ejecución paso a paso

Abrir **2 terminales** en la raíz de este repositorio y seguir los pasos en orden:

1. **Terminal 1 — Iniciar URSim** (esperar ~20 s antes del paso 2):
   ```bash
   ./scripts/02_iniciar_ursim.sh
   ```
   Abrir `http://localhost:6080/vnc.html` en el navegador y encender el robot desde PolyScope (**Robot Power → ON → START**).

2. **Terminal 2 — Conectar ROS 2 y abrir RViz2:**
   ```bash
   ./scripts/03_lanzar_ros2_rviz.sh 127.0.0.1
   ```
   Al mover cualquier articulación o ejecutar un programa en PolyScope, el modelo del UR3e se reflejará en tiempo real en RViz2.

3. **Cargar y ejecutar programas en PolyScope:**
   - Ir a la pestaña **Program → Open**.
   - Seleccionar la carpeta `/ursim/programs/` y elegir el archivo `.urp` deseado.
   - Presionar el botón **Play** en la barra inferior.
   - *Nota:* si PolyScope muestra el aviso *Installation file for program not found*, pulsar **Yes** para usar la instalación `default`.

## Programas `.urp` incluidos (`programs/`)

| Archivo | Tipo de movimiento | Secuencia | Parámetros |
| :--- | :--- | :--- | :--- |
| `p3_movej.urp` | `MoveJ` | `safehome → W1 → W2 → W3 → W4 → safehome` | `60 °/s`, `80 °/s²` |
| `p4_movel.urp` | `MoveL` | `safehome → W1 → W2 → W3 → W4` | `250 mm/s`, `1200 mm/s²` |
| `comparativa.urp` | `MoveJ` + `MoveL` | Secuencia `MoveJ` seguida de secuencia `MoveL` sobre `safehome` y `W1–W4` para comparar trayectoria articular vs. lineal cartesiana en RViz2 | `MoveJ`: `60 °/s`, `80 °/s²` / `MoveL`: `250 mm/s`, `1200 mm/s²` |
| `p6_velocidad_lenta.urp` | `MoveL` | `safehome → W1 → W2 → W3 → W4 → safehome` (velocidad baja) | `60 mm/s`, `250 mm/s²` |
| `p6_velocidad_rapida.urp` | `MoveL` | `safehome → W1 → W2 → W3 → W4 → safehome` (velocidad alta) | `300 mm/s`, `1000 mm/s²` |

## Waypoints utilizados

| Estación | Posición TCP `(x, y, z)` [m] | Ángulos articulares `[J1, J2, J3, J4, J5, J6]` [°] |
| :--- | :--- | :--- |
| `safehome` | `(-0.299, -0.131, 0.303)` | `[0.0, -90.0, 90.0, -90.0, -90.0, 0.0]` |
| `W1` | `(-0.280, -0.200, 0.240)` | `[13.15, -83.23, 100.03, -106.79, -90.0, 13.15]` |
| `W2` | `(-0.280, +0.200, 0.240)` | `[-57.92, -83.23, 100.03, -106.79, -90.0, -57.92]` |
| `W3` | `(-0.360, +0.140, 0.160)` | `[-41.08, -65.16, 99.66, -124.50, -90.0, -41.08]` |
| `W4` | `(-0.360, -0.140, 0.160)` | `[1.42, -65.16, 99.66, -124.50, -90.0, 1.42]` |

## Cierre del entorno

Presionar `Ctrl + C` en la Terminal 2 y detener el contenedor Docker:

```bash
docker compose down
```
