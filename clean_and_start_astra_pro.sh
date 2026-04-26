#!/usr/bin/env bash
set -eo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SELF_PID="$$"

for p in $(ps -eo pid,cmd | grep -E "start_astra_pro_camera.sh|start_astra_pro_all.sh|one_click_astra_pro.sh|clean_and_start_astra_pro.sh|depth_image_proc|point_cloud_xyz_node|astra_camera::OBCameraNodeFactory|component_container --ros-args -r __node:=standalone_container_|rviz2" | grep -v grep | awk '{print $1}'); do
  if [ "$p" = "$SELF_PID" ]; then
    continue
  fi
  kill -9 "$p" 2>/dev/null || true
done

sleep 1

exec "${SCRIPT_DIR}/start_astra_pro_all.sh"
