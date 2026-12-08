# ROS 2 Humble — V2

Créer un nouveau Codespace sur ce dépôt (2 CPU). Le dépôt est le workspace, accessible aussi par `~/ros2_ws`. Le script postCreate clone la branche humble du SCARA, installe les dépendances déclarées avec rosdep et compile. Cette installation n’a pas été testée sur Codespaces. Le dépôt SCARA est externe et ignoré par Git : les modifications locales de celui-ci ne sont pas sauvegardées dans ce dépôt.

Ouvrir le port privé 6080 pour le bureau noVNC (mot de passe ros2cours).

## Turtlesim
Dans trois terminaux :
```bash
ros2 run turtlesim turtlesim_node
ros2 run ros2_basics publisher
ros2 run ros2_basics subscriber
```
Le publisher commande un cercle, le subscriber affiche la pose.

## SCARA
```bash
cd ~/ros2_ws
colcon list
find src/scara_tutorial_ros2 -iname 'README*' -o -name '*.launch.py'
```
Suivre les instructions du dépôt amont : https://github.com/ICube-Robotics/scara_tutorial_ros2/tree/humble . Les noms des launch et dépendances spécifiques n’ont pas pu être vérifiés.

## Recompiler
```bash
cd ~/ros2_ws
colcon build --symlink-install --executor sequential
source install/setup.bash
```
Si l’installation initiale échoue, consulter les logs et relancer `bash .devcontainer/setup.sh` depuis la racine du dépôt après correction. Arrêter le Codespace après usage.
