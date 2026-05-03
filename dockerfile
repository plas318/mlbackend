FROM python:3.10.6

WORKDIR /app

COPY requirements.txt ./

RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    default-mysql-client

RUN pip install --no-cache-dir -r requirements.txt

ADD moonlitBackend /app/moonlitBackend

WORKDIR /app/moonlitBackend

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--log-level", "debug", "moonlitBackend.wsgi:application"]