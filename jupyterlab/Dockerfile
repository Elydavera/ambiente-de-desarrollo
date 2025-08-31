# Usa una imagen base oficial de Jupyter con Python 3.12 
FROM quay.io/jupyter/base-notebook:latest  

# Cambia temporalmente a root para instalaciones de sistema 

USER root  

# 1. Instala dependencias del sistema (incluyendo Java para PySpark) 

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    graphviz \
    git \
    curl \
    openjdk-17-jdk \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* 

ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64

ENV PATH=$JAVA_HOME/bin:$PATH

# 2. Instalar Spark manualmente (recomendado para control total) 

ARG SPARK_VERSION=3.5.3 
ARG HADOOP_VERSION=3 
RUN wget -qO spark.tgz "https://archive.apache.org/dist/spark/spark-${SPARK_VERSION}/spark-${SPARK_VERSION}-bin-hadoop${HADOOP_VERSION}.tgz" && \
    tar xzf spark.tgz -C /opt/ && \
    rm spark.tgz && \
    ln -s "/opt/spark-${SPARK_VERSION}-bin-hadoop${HADOOP_VERSION}" /opt/spark 

# 3. Configurar variables de entorno para Spark

ENV SPARK_HOME=/opt/spark
ENV PATH=$PATH:${SPARK_HOME}/bin
ENV PYSPARK_PYTHON=python3
ENV PYSPARK_DRIVER_PYTHON=python3 

# 4. Copiamos los JAR que se requieren para conectar con spark  

COPY /jar/*.jar ${SPARK_HOME}/jars/ 

# 5. Copia el archivo de requisitos 

COPY requirements.txt /tmp/requirements.txt  

# 6. Instala paquetes de Python desde requirements.txt 

RUN pip install --no-cache-dir -r /tmp/requirements.txt && \
    rm /tmp/requirements.txt && \
    jupyter lab clean  

# 7. Configuración del entorno Jupyter

ENV JUPYTER_ENABLE_LAB=yes \
    GRANT_SUDO=yes \
    CHOWN_HOME=yes \
    CHOWN_HOME_OPTS="-R" \
    LANG=es_ES.UTF-8 


# 9. Vuelve al usuario estándar de Jupyter
USER ${NB_UID}

# 10. Puerto y comando predeterminado 

EXPOSE 8888 

# Comando para ejecutar JupyterLab
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--allow-root", "--no-browser"]
