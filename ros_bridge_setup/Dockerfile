FROM ros:noetic-ros-base

# Install all dependencies (combining step 5 and step 6 & 7 apt installs)
RUN apt-get update && apt-get install -y \
    git \
    ros-noetic-rosserial-arduino \
    ros-noetic-rosserial-python \
    python-is-python3 \
    python3-serial \
    nano \
    && rm -rf /var/lib/apt/lists/*

# Create workspace and clone Unity endpoint
RUN mkdir -p /root/catkin_ws/src
WORKDIR /root/catkin_ws/src
RUN git clone https://github.com/Unity-Technologies/ROS-TCP-Endpoint.git

# Build the workspace
WORKDIR /root/catkin_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Copy your Python script and the start script into the container
COPY mega_bridge.py /root/catkin_ws/src/mega_bridge.py
RUN chmod +x /root/catkin_ws/src/mega_bridge.py

COPY start.sh /start.sh
# THIS IS THE FIX: Remove Windows line endings before making it executable
RUN sed -i 's/\r$//' /start.sh && chmod +x /start.sh

# When the container starts, run this script
ENTRYPOINT ["/start.sh"]