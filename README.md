<h1 align="center">ROS Windows-Arduino Bridge</h1>

<div align="center">

[![Status](https://img.shields.io/badge/status-active-success.svg)]()
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](/LICENSE)

</div>

---

<p align="center"> A complete setup to bridge ROS (running in a Docker container on WSL2) with Unity and a physical Arduino via USB.
    <br> 
</p>

## 📝 Table of Contents

- [About](#about)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting_started)
- [Usage](#usage)
- [Built Using](#built_using)
- [TODO](TODO.md)

## 🧐 About <a name = "about"></a>

This project provides a pre-configured Dockerized ROS Noetic environment that runs on Windows via WSL2. It sets up a communication bridge between:
1. **ROS Noetic** (running inside Docker)
2. **Unity** (via the `ros_tcp_endpoint` package on port 10000)
3. **Arduino** (connected via USB to the host Windows machine, passed through to WSL and Docker)

A custom Python script (`mega_bridge.py`) acts as the middleman, subscribing to the `/arm_joint_states` ROS topic and sending the joint positions to the Arduino over a serial connection.

## 🏁 Prerequisites <a name = "prerequisites"></a>

Before running this setup, ensure you have the following installed on your Windows machine:
- [WSL2](https://learn.microsoft.com/en-us/windows/wsl/install) (Windows Subsystem for Linux)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (configured to use the WSL2 backend)
- [usbipd-win](https://github.com/dorssel/usbipd-win) (for passing USB devices to WSL)

## 🚀 Getting Started <a name = "getting_started"></a>

Follow these instructions to get the environment built and ready.

### 1. Build the Docker Image

This is a one-time step to build the ROS environment container.

1. Open a **PowerShell window as Administrator**.
2. Navigate to the `ros_bridge_setup` folder in this repository:
   ```powershell
   cd path\to\ros_bridge_setup
   ```
3. Build the Docker image:
   ```powershell
   docker build -t my_ros_environment .
   ```

### 2. Enable Execution of PowerShell Scripts

To run the startup script, you may need to allow PowerShell script execution on your system.

Open PowerShell as Administrator and run:
```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```
*(If you do not do this, you might see an error like: "Start-ROS.ps1 cannot be loaded because running scripts is disabled on this system.")*

## 🎈 Usage <a name="usage"></a>

### 1. Configuration (Important!)

Before running the system, you will likely need to configure it for your specific hardware and ROS setup:
- Edit `ros_bridge_setup/mega_bridge.py` to match your specific Arduino model, serial port (default `/dev/ttyACM0`), and ROS message types.

### 2. Running the Bridge

1. Open a standard PowerShell window.
2. Navigate to the root folder of this project (where `Start-ROS.ps1` is located).
3. Run the startup script:
   ```powershell
   .\Start-ROS.ps1
   ```
4. The script will list available USB devices. It will prompt you for the **BUSID** of your Arduino (e.g., `2-1`).
5. Type the BUSID and press Enter. The script will attach the USB device to WSL and start the Docker container.

The startup script will automatically launch:
- `roscore`
- The Unity TCP endpoint (`default_server_endpoint.py`)
- The custom Arduino bridge script (`mega_bridge.py`)

## ⛏️ Built Using <a name = "built_using"></a>

- [ROS Noetic](http://wiki.ros.org/noetic) - Robot Operating System
- [Docker](https://www.docker.com/) - Containerization
- [WSL2](https://learn.microsoft.com/en-us/windows/wsl/) - Linux Environment on Windows
- [usbipd-win](https://github.com/dorssel/usbipd-win) - USB Pass-through
- [Python 3](https://www.python.org/) - Bridge Scripting
