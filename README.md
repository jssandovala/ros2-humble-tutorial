# Cours ROS 2 Humble — GitHub Codespaces

Ubuntu 22.04, image OSRF Desktop Full, bureau léger accessible via noVNC (port 6080). Le bureau fourni par desktop-lite est normalement Fluxbox, et non XFCE.

## Enseignant
1. Créer un dépôt GitHub public personnel et y déposer tous les fichiers, y compris le dossier caché `.devcontainer` (utiliser git de préférence).
2. Code > Codespaces > Create codespace on main. Choisir une machine 2 cœurs si disponible.
3. Attendre la construction. Tester avant le cours sur le réseau de la salle. Cette configuration n'a pas été exécutée sur Codespaces lors de sa création.
4. Partager l'adresse du dépôt. Chaque étudiant utilise son compte personnel et crée son propre Codespace.

## Étudiant
Dans VS Code web, ouvrir l'onglet Ports, puis le port 6080 dans le navigateur. Garder le port privé. Si noVNC demande un mot de passe : `ros2cours` (mot de passe du bureau de démonstration, pas du compte GitHub).

Dans un terminal Bash :
```bash
source /opt/ros/humble/setup.bash
printenv ROS_DISTRO
printenv DISPLAY
ros2 doctor --report
ros2 run turtlesim turtlesim_node
```
Si DISPLAY est absent, essayer `export DISPLAY=:1` après avoir vérifié que le bureau est lancé.

Dans un deuxième terminal :
```bash
ros2 run turtlesim turtle_teleop_key
```
Puis arrêter teleop avec Ctrl+C avant de lancer le contrôleur.

## Topics et services
```bash
ros2 node list
ros2 topic list
ros2 topic echo /turtle1/pose
ros2 topic info /turtle1/cmd_vel
ros2 service call /turtle1/teleport_absolute turtlesim/srv/TeleportAbsolute '{x: 5.0, y: 5.0, theta: 0.0}'
```
## Python
Depuis la racine du dépôt, dans deux terminaux distincts :
```bash
python3 examples/publisher.py
```
```bash
python3 examples/subscriber.py
```
## Outils graphiques
```bash
ros2 run rqt_graph rqt_graph
rviz2
gazebo
```
Lancer séparément. Gazebo Classic est en fin de vie depuis janvier 2025 et peut être lent sans GPU ; privilégier Turtlesim pour le cours.

## Workspace
```bash
cd ~/ros2_ws/src
ros2 pkg create --build-type ament_python --dependencies rclpy geometry_msgs mon_package
cd ~/ros2_ws
colcon build
source install/setup.bash
```
## Gratuité
Utiliser les comptes personnels gratuits et vérifier les quotas GitHub (calcul et stockage). Arrêter le Codespace après le TP et le supprimer une fois les fichiers sauvegardés. Ne pas activer de dépenses payantes. L'image Desktop Full est volumineuse ; le premier démarrage peut être long et la consommation de stockage doit être vérifiée. Le rendu graphique est logiciel, sans GPU dédié.
