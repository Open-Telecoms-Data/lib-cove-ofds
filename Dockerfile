FROM debian:forky

RUN apt update
RUN apt upgrade -y
RUN apt install -y libgdal-dev
RUN apt install -y python3-pip python3-venv
ENV VIRTUAL_ENV=/venv
RUN python3 -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"
WORKDIR /app
COPY . .
RUN pip install --uploaded-prior-to=P7D -e . GDAL==3.13.3
