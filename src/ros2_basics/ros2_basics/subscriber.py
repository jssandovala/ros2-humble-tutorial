import rclpy
from rclpy.node import Node
from turtlesim.msg import Pose

class Subscriber(Node):
    def __init__(self):
        super().__init__('pose_reader')
        self.sub = self.create_subscription(Pose, '/turtle1/pose', self.callback, 10)

    def callback(self, msg):
        self.get_logger().info(f'x={msg.x:.2f}, y={msg.y:.2f}, theta={msg.theta:.2f}', throttle_duration_sec=1.0)

def main():
    rclpy.init()
    node = Subscriber()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == "__main__":
    main()
