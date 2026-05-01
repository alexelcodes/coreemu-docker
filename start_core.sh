#!/bin/bash

# Start Docker if it's not running
if ! pgrep -x "Docker" >/dev/null; then
    echo "Starting Docker..."
    open -a Docker
fi

# Start XQuartz if it's not running
if ! pgrep XQuartz >/dev/null; then
    echo "Starting XQuartz..."
    open -a XQuartz --args -no_startx # Start XQuartz without xterm.
fi

# Wait for XQuartz to become ready
echo "Waiting for XQuartz to become available..."
export PATH="/opt/X11/bin:$PATH"
export DISPLAY=:0
while ! xdpyinfo >/dev/null 2>&1; do
    sleep 1
done

# Allow X11 access
sleep  1
echo "Configuring X11 access..."
xhost +localhost

# Stop the existing container if it is running
echo "Starting the core container..."
docker stop core >/dev/null 2>&1
docker rm core >/dev/null 2>&1

# Start the container
docker run --platform linux/amd64 -itd --name core -e DISPLAY=host.docker.internal:0 \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    --privileged --init --entrypoint /opt/core/venv/bin/core-daemon core

# Launch the GUI
sleep 1
echo "Launching CORE GUI..."
docker exec -it core core-gui
