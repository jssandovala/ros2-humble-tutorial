
#!/usr/bin/env bash

set -eo pipefail

# Localisation du depot GitHub
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
WS="$HOME/ros2_ws"

echo "=== Configuration du workspace ROS 2 ==="

# Creation du lien symbolique
if [ -L "$WS" ]; then
    if [ "$(readlink -f "$WS")" != "$REPO_DIR" ]; then
        echo "ERREUR : lien symbolique incorrect."
        exit 1
    fi
elif [ -e "$WS" ]; then
    BACKUP="${WS}_backup_$(date +%Y%m%d_%H%M%S)"
    mv "$WS" "$BACKUP"
    ln -s "$REPO_DIR" "$WS"
    echo "Ancien workspace sauvegarde dans $BACKUP"
else
    ln -s "$REPO_DIR" "$WS"
fi

cd "$WS"
mkdir -p src

echo "=== Chargement de ROS 2 Humble ==="

source /opt/ros/humble/setup.bash

echo "=== Installation du SCARA ==="

if [ ! -d src/scara_tutorial_ros2 ]; then
    git clone \
        --branch humble \
        --single-branch \
        --recurse-submodules \
        https://github.com/ICube-Robotics/scara_tutorial_ros2.git \
        src/scara_tutorial_ros2
fi

echo "=== Installation des dependances ==="

sudo apt-get update

if [ ! -f /etc/ros/rosdep/sources.list.d/20-default.list ]; then
    sudo rosdep init
fi

rosdep update

rosdep install \
    --from-paths src \
    --ignore-src \
    --rosdistro humble \
    -y

echo "=== Compilation du workspace ==="

colcon build \
    --symlink-install \
    --executor sequential

echo "=== Configuration du bashrc ==="

SOURCE_LINE='[ -f "$HOME/ros2_ws/install/setup.bash" ] && source "$HOME/ros2_ws/install/setup.bash"'

if ! grep -Fxq "$SOURCE_LINE" "$HOME/.bashrc"; then
    echo "$SOURCE_LINE" >> "$HOME/.bashrc"
fi

echo "=== Installation terminee ==="
echo "Workspace : $WS"
echo "Chemin reel : $REPO_DIR"