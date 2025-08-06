#!/bin/bash

# ===============================
# 🛰️ Script de configuración de entorno para GOES Pipeline
# Copia todo el código y guárdalo como setup_env.sh en la raíz de tu proyecto.
# En terminal (Linux/macOS), corre:
# chmod +x setup_env.sh
# ./setup_env.sh
# ===============================

echo "🔧 Creando entorno virtual 'goes_env'..."
python3 -m venv goes_env

echo "⚙️ Activando entorno..."
source goes_env/bin/activate

echo "📦 Instalando dependencias..."
pip install --upgrade pip

# === Requisitos con comentarios ===
pip install s3fs           # Acceso a archivos S3 de AWS (para descargas .nc)
pip install xarray         # Lectura y análisis de datos multidimensionales como los .nc
pip install numpy          # Cálculos numéricos y manejo de arrays
pip install matplotlib     # Visualización de imágenes y datos
pip install cartopy        # Proyecciones geográficas y mapas
pip install tqdm           # Barras de progreso elegantes
pip install schedule       # Programación de tareas repetitivas (cada N minutos)
pip install aiofiles       # Acceso asincrónico a archivos (si usas asyncio)
pip install requests       # Solicitudes HTTP si en algún punto consultas APIs

echo "✅ Entorno creado y dependencias instaladas."
echo "💡 Usa 'source goes_env/bin/activate' para activarlo después."
