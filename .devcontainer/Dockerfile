FROM osrf/ros:humble-desktop-full
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends sudo git python3-colcon-common-extensions python3-rosdep ros-humble-turtlesim ros-humble-rqt-graph ros-humble-gazebo-ros-pkgs mesa-utils && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash vscode && echo 'vscode ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/vscode && chmod 0440 /etc/sudoers.d/vscode
RUN echo 'source /opt/ros/humble/setup.bash' >> /home/vscode/.bashrc && mkdir -p /home/vscode/ros2_ws/src && chown -R vscode:vscode /home/vscode
ENV LIBGL_ALWAYS_SOFTWARE=1
