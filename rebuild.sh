cd /home/kaiapi/247bot

docker stop aiasaka || true
docker rm aiasaka || true
docker rmi aiasaka || true

docker build --no-cache -t aiasaka .
