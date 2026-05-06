# Show available USB devices
usbipd list

# Ask for the BUSID
$BusId = Read-Host "Enter the BUSID for the Arduino (e.g., 2-1)"

# Attach the USB to WSL
Write-Host "Attaching USB $BusId to WSL..." -ForegroundColor Green
usbipd attach --wsl --busid $BusId

# Give Linux 3 seconds to mount the device file
Write-Host "Waiting 3 seconds for WSL to mount the device..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Run the pre-built Docker container inside WSL
Write-Host "Launching ROS Environment..." -ForegroundColor Green
wsl docker run -it --rm --name ros_bridge -p 10000:10000 --device=/dev/ttyACM0 my_ros_environment