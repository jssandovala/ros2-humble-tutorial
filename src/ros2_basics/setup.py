from setuptools import setup
setup(name='ros2_basics', version='0.1.0', packages=['ros2_basics'],
      data_files=[('share/ament_index/resource_index/packages', ['resource/ros2_basics']), ('share/ros2_basics', ['package.xml'])],
      install_requires=['setuptools'], zip_safe=True, maintainer='ROS course', maintainer_email='course@example.invalid', description='Turtlesim examples', license='Apache-2.0',
      entry_points={'console_scripts': ['publisher = ros2_basics.publisher:main', 'subscriber = ros2_basics.subscriber:main']})
