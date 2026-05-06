#!/bin/bash

# Source ROS and your workspace
source /opt/ros/noetic/setup.bash
source /root/catkin_ws/devel/setup.bash

echo "Starting roscore..."
roscore &
sleep 3 # Wait a few seconds for roscore to initialize

echo "Setting ROS IP..."
rosparam set ROS_IP 0.0.0.0

echo "Starting Unity TCP Endpoint..."
rosrun ros_tcp_endpoint default_server_endpoint.py &
sleep 3

echo "Starting Arduino Mega Bridge..."
python3 /root/catkin_ws/src/mega_bridge.py
