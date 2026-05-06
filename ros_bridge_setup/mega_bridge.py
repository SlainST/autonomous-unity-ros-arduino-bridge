#!/usr/bin/env python3
import rospy
import serial
from sensor_msgs.msg import JointState
#libraries doesnt need to installed to host computer


try:
    ser = serial.Serial('/dev/ttyACM0', 115200, timeout=0.05)  # ttyACM0 can be changed according to ardunio type
    print("Successfully connected to Arduino Mega!")
except Exception as e:
    print(f"Failed to connect to /dev/ttyACM0: {e}")
    exit(1)

def joint_callback(msg):
    pos_string = ",".join(str(round(p, 4)) for p in msg.position)
    serial_packet = f"JOINTS,{pos_string}\n"
    ser.write(serial_packet.encode('utf-8'))
    if ser.in_waiting > 0:
        rospy.loginfo(ser.readline().decode('utf-8').strip())

if __name__ == '__main__':
    rospy.init_node('mega_custom_bridge')
    rospy.Subscriber('/arm_joint_states', JointState, joint_callback)
    rospy.spin()
