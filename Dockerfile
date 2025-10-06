# ./Dockerfile
# Set the existing Kong image as the base
FROM kong/kong-gateway:3.8
USER root
# 💥 Install Python + dependencies
RUN apt-get update && apt-get install -y python3 python3-pip
RUN pip3 install kong-pdk

COPY --chown=kong --chmod=555  myplugin.py  /usr/local/share/lua/5.1/kong/python-plugins/

# Initialize Kong
USER kong

EXPOSE 8000 8443 8001 8444
STOPSIGNAL SIGQUIT
HEALTHCHECK --interval=10s --timeout=10s --retries=10 CMD kong health
CMD ["kong", "docker-start"]





# FROM kong/kong-gateway:3.8

# USER root
# RUN apt-get update && apt-get install -y python3 python3-pip
# RUN pip3 install kong-pdk

# #RUN mkdir -p /usr/local/kong/python_plugin

# # Copy plugin into container
# COPY myplugin.py  /usr/local/share/lua/5.1/kong/python-plugins/

# USER kong