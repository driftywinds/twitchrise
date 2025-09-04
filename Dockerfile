FROM python:3.13.7-alpine

ENV PYTHONUNBUFFERED=1
WORKDIR /app

# Install dependencies
COPY requirements.txt .
COPY head.py .

RUN pip install --no-cache-dir -r requirements.txt

CMD ["/usr/local/bin/python3", "head.py"]
