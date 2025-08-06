@echo off
REM =========================================
REM Script de instalación de entorno Conda para GOES-19 (Windows)
REM Requiere tener Miniconda o Anaconda preinstalado
REM =========================================

REM Nombre del entorno
:: set ENV_NAME=goes_env
set ENV_NAME=noaaG19_01w

REM Crear entorno con Python 3.9
echo 🚀 Creando entorno %ENV_NAME% con Python 3.10...
conda create -n %ENV_NAME% python=3.10 -y

REM Activar entorno
echo ✅ Activando entorno %ENV_NAME%...
call conda activate %ENV_NAME%

REM Instalar paquetes esenciales
echo 📦 Instalando bibliotecas principales...
:: conda install -y numpy matplotlib pandas tqdm
echo 🧮 numpy: operaciones matemáticas y arreglos de alto rendimiento
conda install -c conda-forge numpy -y

echo 📊 matplotlib: generación de gráficos y visualizaciones básicas
conda install -c conda-forge matplotlib -y

echo 🗂️ pandas: manipulación de estructuras tabulares como DataFrames
conda install -c conda-forge pandas -y

echo 📈 tqdm: visualización de barras de progreso en loops
conda install -c conda-forge tqdm -y

echo.

REM Instalar bibliotecas específicas para imágenes satelitales y mapas
echo 🛰️ Instalando librerías para procesamiento satelital...
:: conda install -y -c conda-forge xarray cartopy netcdf4 s3fs opencv scikit-image
echo 📦 xarray: manejo de datos multidimensionales (ideal para .nc, NetCDF)
conda install -c conda-forge xarray -y

echo 🗺️ cartopy: generación de mapas y transformaciones geográficas
conda install -c conda-forge cartopy -y

echo 📄 netcdf4: soporte para archivos NetCDF (lectura/escritura)
conda install -c conda-forge netcdf4 -y

echo ☁️ s3fs: acceso a buckets de AWS S3 como si fueran sistemas de archivos
conda install -c conda-forge s3fs -y

echo 🎞️ opencv: procesamiento avanzado de imágenes (detección, filtros, etc.)
conda install -c conda-forge opencv -y

echo 🧪 scikit-image: herramientas de análisis de imágenes científicas
conda install -c conda-forge scikit-image -y


REM Instalar scheduler
echo 🕒 Instalando schedule para tareas programadas...
pip install schedule

echo ✅ Entorno %ENV_NAME% listo para usar.

REM Mostrar instrucciones finales
echo.
echo ----------------------------------------
echo Para usar el entorno, ejecuta:
echo     conda activate %ENV_NAME%
echo Luego ejecuta tus scripts con Python.
echo ----------------------------------------
pause
