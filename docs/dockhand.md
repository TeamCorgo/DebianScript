# Docker Containers

## Hawser

```bash
sudo docker run -d \
  --name Hawser \
  --restart unless-stopped \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e TOKEN=XXXXXXXXXXXXXXXX \
  -p 2376:2376 \
  ghcr.io/finsys/hawser:latest
```

## Dockhand
```bash
sudo docker run -d \
  --name Dockhand \
  --restart unless-stopped \
  -p 3000:3000 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v dockhand:/app/data \
  fnsys/dockhand:latest
  ```