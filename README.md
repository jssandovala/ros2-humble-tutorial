# ROS 2 Humble Tutorial

A ready-to-use ROS 2 Humble environment for GitHub Codespaces, allowing you to learn and experiment with ROS 2 directly from your web browser without installing any software on your computer.

## 1. Start the environment

Click [Open in GitHub Codespaces](https://codespaces.new/jssandovala/ros2-humble-tutorial), select a 2-core machine and click on **Create codespace**.

Visual Studio Code (VS Code) will automatically open in your browser. Wait a few minutes for the environment to be fully installed and configured.

All commands in this tutorial must be executed in the integrated terminal of VS Code. To open a terminal, select **Terminal → New Terminal**.

## 2. Open the graphical desktop

To visualize ROS 2 graphical applications:

- Open the **PORTS** tab in the bottom panel of VS Code.
- Locate port **6080**, corresponding to the Linux desktop.
- Click on the **Open in Browser** icon.
- Enter the password `ros2cours` if requested.

The Linux desktop will open in a new browser tab. Keep both the VS Code and graphical desktop tabs open throughout the tutorial.

## 3. Launch Turtlesim

Turtlesim is a lightweight simulator designed to introduce the basic concepts of ROS 2, including nodes, topics, publishers and subscribers.

Open a terminal and run:

```bash
ros2 run turtlesim turtlesim_node
```

Switch to the graphical desktop tab. You should see a window containing a turtle.

Keep this terminal running.

## 4. Run the publisher

A publisher is a ROS 2 component that sends messages through a topic.

Open a second terminal and run:

```bash
cd ~/ros2_ws
source install/setup.bash
ros2 run ros2_basics publisher
```

Observe the messages displayed in the terminal and the behaviour of the turtle in the simulator.

Keep this terminal running.

## 5. Run the subscriber

A subscriber is a ROS 2 component that receives messages from a topic.

Open a third terminal and run:

```bash
cd ~/ros2_ws
source install/setup.bash
ros2 run ros2_basics subscriber
```

Observe the messages received by the subscriber in the terminal.

## 6. Visualize the ROS 2 network

ROS 2 nodes communicate with each other through topics. The `rqt_graph` tool provides a graphical representation of these interactions.

Open a fourth terminal and run:

```bash
rqt_graph
```

Switch to the graphical desktop tab and identify the different nodes, topics and connections between them.

## 7. Explore the ROS 2 environment

Open an additional terminal and use the following commands to explore the running ROS 2 system.

List all active nodes:

```bash
ros2 node list
```

List all available topics:

```bash
ros2 topic list
```

Display information about a topic:

```bash
ros2 topic info /turtle1/cmd_vel
```

Display the messages published on a topic:

```bash
ros2 topic echo /turtle1/pose
```

You can stop a running command by pressing `Ctrl+C` in its terminal.

## 8. Stop the environment

When you finish working, stop your Codespace to avoid unnecessary consumption of your monthly free computing quota.

Go to [My Codespaces](https://github.com/codespaces) and select **Stop codespace**.

To resume your work later, reopen your existing Codespace instead of creating a new one.

## Further reading

For more information, follow the [official ROS 2 Humble tutorials](https://docs.ros.org/en/humble/Tutorials.html).