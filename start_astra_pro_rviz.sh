#!/usr/bin/env bash
set -eo pipefail

DRIVER_WS_DEFAULT="/home/koji/aobizhongguang_astraprosm_ws"
DRIVER_WS="${ASTRA_DRIVER_WS:-${DRIVER_WS_DEFAULT}}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RVIZ_CONFIG="${SCRIPT_DIR}/astrapro_pointcloud.rviz"

if [ ! -f "/opt/ros/humble/setup.bash" ]; then
  printf 'ROS 2 Humble not found at /opt/ros/humble/setup.bash\n' >&2
  exit 1
fi

if [ ! -f "${DRIVER_WS}/install/setup.bash" ]; then
  printf 'Driver workspace not found: %s/install/setup.bash\n' "${DRIVER_WS}" >&2
  exit 1
fi

if [ ! -f "${RVIZ_CONFIG}" ]; then
  printf 'RViz config not found: %s\n' "${RVIZ_CONFIG}" >&2
  exit 1
fi

source /opt/ros/humble/setup.bash
source "${DRIVER_WS}/install/setup.bash"

exec rviz2 -d "${RVIZ_CONFIG}"
