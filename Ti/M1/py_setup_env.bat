@echo off
echo ==== CREANDO ENTORNO VIRTUAL para Windows ====

python -m venv goes_env

echo ==== ACTIVANDO ENTORNO ====
call goes_env\Scripts\activate

echo ==== INSTALANDO DEPENDENCIAS ====
pip install -r requirements.txt

echo ==== ENTORNO LISTO ====

:: -----------------------------------------------------------

@echo off
echo ===============================
echo 🛰️  Configuración de entorno GOES Pipeline (Windows)
echo ===============================
:: Haz doble clic en el archivo, o abre cmd y ejecuta:
:: setup_env.bat

:: Crear entorno virtual
echo 🔧 Creando entorno virtual 'goes_env'...
:: python -m venv goes_env
:: goes_env es el nombre del entorno
python -m venv goes_env

:: Activar entorno virtual temporalmente
echo ⚙️ Activando entorno...
call goes_env\Scripts\activate

:: Instalar dependencias
echo 📦 Instalando dependencias...
python -m pip install --upgrade pip

:: Requisitos con comentarios (ver documentación)
pip install s3fs           
:: Acceso a archivos en AWS S3
pip install xarray         
:: Análisis de datos en formato NetCDF (.nc)
pip install numpy          
:: Operaciones numéricas y arrays
pip install matplotlib     
:: Graficación y visualización
pip install cartopy        
:: Proyecciones y mapas geográficos
pip install tqdm           
:: Barras de progreso en consola
pip install schedule       
:: Programación de tareas por tiempo
pip install aiofiles       
:: Acceso asincrónico a archivos
pip install requests       
:: Para acceder a servicios web (si aplica)

echo.
echo ✅ Entorno creado y dependencias instaladas correctamente.
echo.
echo 💡 Usa "call goes_env\Scripts\activate" para activarlo manualmente más adelante.
pause

:: --------------------------------------------------------------------

@echo off
REM ====================================================
REM Script para crear y preparar el entorno para GOES-19
REM Compatible con Windows
REM ====================================================

REM --- Paso 1: Crear entorno virtual en carpeta 'goes_env'
python -m venv goes_env

REM --- Paso 2: Activar el entorno virtual
call goes_env\Scripts\activate

REM --- Paso 3: Actualizar pip (opcional pero recomendado)
python -m pip install --upgrade pip

REM --- Paso 4: Instalar bibliotecas necesarias
REM s3fs: Acceso a S3 sin credenciales (anon=True)
REM xarray, numpy: Procesamiento de datos satelitales
REM matplotlib, cartopy: Visualización de imágenes
REM tqdm: Barra de progreso para descargas
REM schedule: Programar tareas por intervalos
REM colorama: Mejorar salida en consola de Windows
REM concurrent-log-handler: Logs multiproceso seguros (opcional)
pip install s3fs xarray numpy matplotlib cartopy tqdm schedule colorama

REM --- Paso 5: Confirmación
echo.
echo ✅ Entorno creado y bibliotecas instaladas con éxito.
echo Puedes activar el entorno después con:
echo call goes_env\Scripts\activate

