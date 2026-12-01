FROM alpine:latest

RUN apk add --no-cache openssh-server bash curl iputils iproute2 python3

# Configurar SSH de teste para simular acesso à Workstation do GEOSER
RUN ssh-keygen -A && \
    echo "root:geoser2026" | chpasswd && \
    adduser -D -s /bin/bash pesquisador && \
    echo "pesquisador:geoser2026" | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Criar script de boas-vindas da Workstation GEOSER
RUN echo "echo '=== BEM-VINDO À WORKSTATION 01 - LAB GEOSER (SALA 201 CT-12) ==='" >> /home/pesquisador/.bashrc && \
    echo "echo 'Softwares instalados: QGIS 3.34 LTR, GRASS GIS, Python 3.12 (GDAL, Rasterio)'" >> /home/pesquisador/.bashrc

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
