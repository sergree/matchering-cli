FROM python:3.9-slim

RUN apt-get update && apt-get install -y libsndfile1 ffmpeg && rm -rf /var/lib/apt/lists/*
COPY requirements.txt mg_cli.py /app/
RUN cd /app && pip install --no-cache-dir -r requirements.txt
WORKDIR /data
ENTRYPOINT ["python3", "/app/mg_cli.py"]
