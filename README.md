# Apache Web Server on Docker (Amazon Linux)

A simple Docker image that serves `index.html` with Apache (httpd), run on AWS EC2.

## Files

- `Dockerfile`: builds the image
- `index.html`: the web page
- `README.md`: this guide

## Prerequisites

- An EC2 instance with Docker installed and running
- Security group allowing inbound TCP port 80
- At least 2 GB of RAM, or swap space (see Troubleshooting)

## Dockerfile

```dockerfile
FROM amazonlinux
RUN dnf install httpd -y
WORKDIR /var/www/html
COPY index.html .
EXPOSE 80
CMD ["httpd", "-D", "FOREGROUND"]
```

## Build and run

1. Create a web page, if you don't have one:
   ```bash
   echo "<h1>Hello from Docker</h1>" > index.html
   ```
2. Build the image:
   ```bash
   docker build -t w1 .
   ```
3. Run the container:
   ```bash
   docker run -d --name web -p 80:80 w1
   ```
4. Check it:
   ```bash
   docker ps
   curl http://localhost
   ```
5. Open `http://<EC2-public-IP>` in a browser.

## Troubleshooting

**Container exits immediately:** `systemctl` doesn't work in a normal container. Run `httpd` in the foreground, as in the Dockerfile above. Check errors with `docker logs web`.

**Build or instance freezes:** the instance may be out of memory. Add swap:

```bash
sudo dd if=/dev/zero of=/swapfile bs=1M count=2048
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
```

**Container name already in use:**

```bash
docker rm -f web
```

## Upload to GitHub

1. Create an empty repository on GitHub (without a README).
2. Install Git on the instance:
   ```bash
   sudo dnf install git -y
   ```
3. From the project folder, commit and push:
   ```bash
   git init
   git config user.name "Your Name"
   git config user.email "you@example.com"
   git add Dockerfile index.html README.md
   git commit -m "Add Apache Docker project"
   git branch -M main
   git remote add origin https://github.com/<username>/<repo>.git
   git push -u origin main
   ```
4. When asked for a password, paste a GitHub **personal access token** (Settings → Developer settings → Personal access tokens). Your account password won't work.
