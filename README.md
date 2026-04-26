# Astra Pro S/M ROS 2 quick start

This folder provides a local launcher for the Orbbec Astra Pro device that is
currently connected on this machine.

## What this setup uses

- ROS 2: `Humble`
- Driver workspace: `/home/koji/aobizhongguang_astraprosm_ws`
- Camera driver: `astra_camera::OBCameraNodeFactory`
- Point cloud: `depth_image_proc point_cloud_xyz_node`

The local scripts default to the built local workspace above. If you move the
driver workspace later, set `ASTRA_DRIVER_WS` before launching.

## Verified device state

The camera is detected by `lsusb` as:

- `2bc5:0403 Orbbec Astra Pro`
- `2bc5:0501 Orbbec Astra Pro HD Camera`

The main driver node has been verified to publish:

- `/camera/color/image_raw`
- `/camera/depth/image_raw`
- `/camera/depth/camera_info`
- `/camera/ir/image_raw`

This wrapper also publishes:

- `/camera/depth/points`

## Run

One-click start:

```bash
cd "/home/koji/桌面/aobizhongguang astraprosm"
./one_click_astra_pro.sh
```

Start the camera and point cloud:

```bash
cd "/home/koji/桌面/aobizhongguang astraprosm"
chmod +x start_astra_pro_camera.sh start_astra_pro_rviz.sh start_astra_pro_all.sh
./start_astra_pro_camera.sh
```

Open RViz in another terminal:

```bash
cd "/home/koji/桌面/aobizhongguang astraprosm"
./start_astra_pro_rviz.sh
```

Start both together:

```bash
cd "/home/koji/桌面/aobizhongguang astraprosm"
./start_astra_pro_all.sh
```

## Validation commands

```bash
source /opt/ros/humble/setup.bash
source /home/koji/aobizhongguang_astraprosm_ws/install/setup.bash
ros2 topic list | grep /camera
ros2 topic hz /camera/depth/image_raw
ros2 topic hz /camera/depth/points
ros2 topic echo /camera/depth/points --once
```

## Notes

The independent source workspace was copied into `/home/koji/aobizhongguang_astraprosm_ws`
and built successfully there. It is kept outside the desktop folder because ROS 2
IDL generation on this machine breaks when the workspace path contains spaces or
non-ASCII characters.

The custom point cloud components inside `astra_camera` are present in source,
but still failed to load here through `ros2 component standalone` because the resource
is not exported correctly in the built workspace. Using `depth_image_proc`
avoids that issue and still gives a stable `/camera/depth/points` topic.
