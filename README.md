# docker-compose-desktop
Este proyecto contiene un archivo `docker-compose.yml` que define un ambiente de desarrollo con JupyterLab y otros servicios necesarios. A continuación se explica el contenido y los pasos para construir y ejecutar el entorno.

## Contenido del `docker-compose.yml`

El archivo incluye los siguientes servicios principales:

- **jupyterlab**: Servicio basado en una imagen personalizada de JupyterLab, configurado para exponer el puerto 8888 y montar volúmenes locales para persistencia de datos y código.
- **Dependencias adicionales**: Puedes agregar otros servicios como bases de datos, servidores web, etc., según tus necesidades.

Ejemplo básico de la sección de JupyterLab en `docker-compose.yml`:

```yaml
services:
    jupyterlab:
        build: ./jupyterlab
        ports:
            - "8888:8888"
        volumes:
            - ./workspace:/home/jovyan/work
        environment:
            - JUPYTER_TOKEN=tu_token
```

## Imagen personalizada de JupyterLab

En la carpeta `jupyterlab/` debe existir un `Dockerfile` que define la imagen personalizada. Ejemplo:

```dockerfile
FROM jupyter/base-notebook:latest
RUN pip install numpy pandas matplotlib
```

## Comandos para construir la imagen de JupyterLab

Desde la raíz del proyecto, ejecuta:

```bash
docker-compose build jupyterlab
```

Esto construirá la imagen personalizada usando el `Dockerfile` especificado.

## Ejecución del entorno con Docker Compose

Para iniciar todos los servicios definidos en el `docker-compose.yml`, ejecuta:

```bash
docker-compose up
```

Esto levantará JupyterLab y cualquier otro servicio definido. Accede a JupyterLab desde tu navegador en [http://localhost:8888](http://localhost:8888) usando el token configurado.

## Resumen de pasos

1. Modifica el `Dockerfile` en `jupyterlab/` según tus necesidades.
2. Construye la imagen personalizada:
     ```bash
     docker-compose build jupyterlab
     ```
3. Inicia el entorno:
     ```bash
     docker-compose up
     ```
4. Accede a JupyterLab en tu navegador.

Para más detalles, revisa y adapta el archivo `docker-compose.yml` y el `Dockerfile` según los requerimientos de tu proyecto.