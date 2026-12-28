FROM python:3.12-slim
WORKDIR /app
COPY fizo_nickchi_bot.zip /tmp/bot.zip
RUN python -m zipfile -e /tmp/bot.zip /tmp/x && cp -a /tmp/x/fizo/. /app/ && pip install --no-cache-dir -r requirements.txt
CMD ["python", "-u", "main.py"]
