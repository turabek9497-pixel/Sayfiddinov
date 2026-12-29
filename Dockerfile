FROM python:3.12-slim
WORKDIR /app
COPY FIZO_UTAGGER.zip .
RUN python -m zipfile -e FIZO_UTAGGER.zip .
WORKDIR /app/FIZO_UTAGGER
RUN pip install --no-cache-dir -r requirements.txt
CMD ["python","main.py"]
