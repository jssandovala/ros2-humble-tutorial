# ROS 2 Humble Tutorial

A ready-to-use ROS 2 Humble environment for GitHub Codespaces.

## 1. Start the environment

Click [Open in GitHub Codespaces](https://codespaces.new/jssandovala/ros2-humble-tutorial) and wait for the setup to complete.

## 2. Run the publisher

Open a terminal:

```bash
cd ~/ros2_ws
source install/setup.bash
ros2 run ros2_basics publisher
```

## 3. Run the subscriber

Open a second terminal:

```bash
cd ~/ros2_ws
source install/setup.bash
ros2 run ros2_basics subscriber
```

## 4. Visualize the ROS 2 network

Open a third terminal:

```bash
rqt_graph
```

Open port 6080 to access the graphical desktop. The password is `ros2cours`.

Stop your Codespace when you finish working.