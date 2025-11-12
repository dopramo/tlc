FROM xinntao/basicvsr-rt:latest


WORKDIR /app

RUN apt-get update && apt-get install -y python3 python3-pip ffmpeg git && rm -rf /var/lib/apt/lists/*

COPY . /app
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

EXPOSE 8080
ENV PORT=8080

ENTRYPOINT ["/app/entrypoint.sh"]

