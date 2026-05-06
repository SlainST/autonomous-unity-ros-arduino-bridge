# To-Do List

- [ ] **Custom Arduino Configuration**: Modify `ros_bridge_setup/mega_bridge.py` to match your specific Arduino model, baud rate, and ROS message types (currently subscribed to `/arm_joint_states`).
- [ ] **Dynamic USB Ports**: Make the USB port (`/dev/ttyACM0`) a configurable ROS parameter instead of hardcoding it in the script.
- [ ] **Error Handling**: Add better error recovery in `mega_bridge.py` in case the Arduino is disconnected during runtime.
- [ ] **Documentation**: Expand the README with examples of the expected serial packet format (`JOINTS,pos1,pos2...`).