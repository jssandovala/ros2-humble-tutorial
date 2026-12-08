FROM osrf/ros:humble-desktop-full

ENV DEBIAN_FRONTEND=noninteractive

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo \
    git \
    python3-pip \
    python3-dev \
    build-essential \
    python3-colcon-common-extensions \
    python3-rosdep \
    ros-humble-turtlesim \
    ros-humble-rqt-graph \
    ros-humble-gazebo-ros-pkgs \
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Python requirements
COPY requirements.txt /tmp/requirements.txt

# Compatible Python build tools
RUN python3 -m pip install --no-cache-dir \
    setuptools==69.5.1 \
    wheel==0.43.0

# Install NumPy before compiling Robotics Toolbox
RUN python3 -m pip install --no-cache-dir \
    numpy==1.26.4 \
    scipy==1.11.4

# Install robotics libraries
RUN python3 -m pip install --no-cache-dir \
    --no-build-isolation \
    -r /tmp/requirements.txt

# Create Codespaces user
RUN useradd -m -s /bin/bash vscode \
    && echo 'vscode ALL=(ALL) NOPASSWD:ALL' \
    > /etc/sudoers.d/vscode \
    && chmod 0440 /etc/sudoers.d/vscode

# ROS 2 environment
RUN echo 'source /opt/ros/humble/setup.bash' \
    >> /home/vscode/.bashrc

# Software rendering for graphical applications
ENV LIBGL_ALWAYS_SOFTWARE=1

# Validate Python robotics environment
RUN python3 -m pip check

RUN python3 -c "\
import numpy; \
import scipy; \
import matplotlib; \
import roboticstoolbox as rtb; \
import pyquaternion; \
robot = rtb.models.DH.Puma560(); \
robot.fkine(robot.qz); \
robot.jacob0(robot.qz); \
robot.inertia(robot.qz); \
print('Robotics Toolbox validation: OK')"

# Validate ROS 2 Python interface
RUN /bin/bash -c "source /opt/ros/humble/setup.bash \
    && python3 -c 'import rclpy; print(\"ROS 2 Python: OK\")'"