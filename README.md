# CORE Network Emulator (Docker)

Guide to run CORE Network Emulator using Docker with GUI (XQuartz).

---

## Official docs

https://coreemu.github.io/core/install_docker.html

---

## 1. Install Docker

```bash
brew install --cask docker
open -a Docker
docker version
```

---

## 2. Clone CORE repo

```bash
git clone https://github.com/coreemu/core.git
```

---

## 3. Replace Dockerfile

```bash
cp Dockerfile.ubuntu core/dockerfiles/Dockerfile.ubuntu
```

---

## 4. Build CORE Docker image

```bash
cd core
sudo docker build --platform linux/amd64 -t core -f dockerfiles/Dockerfile.ubuntu .
docker images | grep core
```

---

## 5. Install XQuartz (GUI)

```bash
brew install --cask xquartz
open -a XQuartz
```

Allow network connections in XQuartz (required for GUI from Docker):

XQuartz → Preferences → Security → Allow connections from network clients

More info:
https://gist.github.com/sorny/969fe55d85c9b0035b0109a31cbcb088

---

## 6. Run the startup script

```bash
cd ..
chmod +x start_core.sh
./start_core.sh
```

This script:

- starts XQuartz
- sets up X11
- runs container
- launches CORE GUI

---

## 7. Add alias (optional)

```bash
echo 'alias core-start="$PWD/start_core.sh"' >> ~/.zshrc
source ~/.zshrc
```

Run:

```bash
core-start
```

---

## 8. Check inside container (optional)

```bash
sudo docker run -it core bash
ls /opt/core/
```

---

## Files

- `Dockerfile.ubuntu`
- `start_core.sh`
