# Update system
sudo apt update
 
# Install Docker
sudo apt install docker.io -y
 
# Start Docker service & enable auto-start
sudo systemctl start docker
sudo systemctl enable docker
 
# Verify installation
sudo docker version
 
mkdir flask-docker
cd flask-docker

-> nano app.py
from flask import Flask
app = Flask(__name__)
@app.route('/')
def home():
    return "Hello from Dockerized Flask App on GCP!"
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)

-> nano requirements.txt
flask

-> nano Dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY app.py .
EXPOSE 8080
CMD ["python", "app.py"]

gcloud artifacts repositories create flask-repo \
  --repository-format=docker \
  --location=us-central1 \
  --description="Flask docker repo"

gcloud auth configure-docker us-central1-docker.pkg.dev

docker build -t us-central1-docker.pkg.dev/robust-arcadia-475009-p4/flask-repo/flask-gcp-app:v1 .

docker push us-central1-docker.pkg.dev/robust-arcadia-475009-p4/flask-repo/flask-gcp-app:v1

docker run -p 8080:8080 us-central1-docker.pkg.dev/robust-arcadia-475009-p4/flask-repo/flask-gcp-app:v1

final output: " Hello from Dockerized Flask App on GCP! "

 
# Check containers 
sudo docker ps (running)
sudo docker ps -a (running + stopped)
 
# Cleanup Commands
sudo docker image prune -a      # delete unused images
sudo docker container prune      # delete stopped containers
 
# Stop / Start containers
sudo docker stop <container_id>
sudo docker start <container_id>
sudo docker ps(running)
