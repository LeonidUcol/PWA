# setup_env_conda.sh
# Este script configura un entorno Conda para el procesamiento de datos satelitales GOES-19

# 1. Nombre del entorno noaaG19_01w
# ENV_NAME="goes_env"
ENV_NAME="noaaG19_01l"

# 2. Crear entorno con Python 3.10 (recomendado para compatibilidad con cartopy y opencv)
echo "🔧 Creando entorno Conda: $ENV_NAME"
conda create -y -n $ENV_NAME python=3.10

# 3. Activar el entorno
conda activate $ENV_NAME || source activate $ENV_NAME

# 4. Instalar bibliotecas necesarias
# - s3fs: para acceder a AWS S3 anónimamente
# - xarray: para manipulación de datos satelitales
# - numpy: para cálculos numéricos
# - matplotlib: para visualización
# - cartopy: para proyecciones geográficas
# - tqdm: barra de progreso
# - schedule: ejecución periódica de tareas
# - opencv: (opcional) procesamiento de imagenes

echo "📦 Instalando bibliotecas necesarias..."
#conda install -y -c conda-forge s3fs xarray numpy matplotlib cartopy tqdm schedule opencv

echo 📦 Instalando bibliotecas principales...
echo 🧮 numpy: operaciones matemáticas y arreglos de alto rendimiento
conda install -c conda-forge numpy -y

echo 📊 matplotlib: generación de gráficos y visualizaciones básicas
conda install -c conda-forge matplotlib -y

echo 🗂️ pandas: manipulación de estructuras tabulares como DataFrames
conda install -c conda-forge pandas -y

echo 📈 tqdm: visualización de barras de progreso en loops
conda install -c conda-forge tqdm -y

echo.

echo 🛰️ Instalando librerías para procesamiento satelital...
echo 📦 xarray: manejo de datos multidimensionales ideal para .nc, NetCDF
conda install -c conda-forge xarray -y

echo 🗺️ cartopy: generación de mapas y transformaciones geográficas
conda install -c conda-forge cartopy -y

echo 📄 netcdf4: soporte para archivos NetCDF lectura/escritura
conda install -c conda-forge netcdf4 -y

echo ☁️ s3fs: acceso a buckets de AWS S3 como si fueran sistemas de archivos
conda install -c conda-forge s3fs -y

echo 🎞️ opencv: procesamiento avanzado de imágenes detección, filtros, etc.
conda install -c conda-forge opencv -y

echo 🧪 scikit-image: herramientas de análisis de imágenes científicas
conda install -c conda-forge scikit-image -y

# 5. Confirmación
echo "✅ Entorno '$ENV_NAME' creado y configurado con éxito."
