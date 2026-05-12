docker run -d \
  --name 247bot \
  --restart unless-stopped \
  --env-file .env \
  247bot
