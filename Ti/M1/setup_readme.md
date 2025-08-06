# 📦 Manual de Instalación del Entorno - GOES-19 Pipeline

Este documento contiene los pasos necesarios para instalar el entorno de desarrollo para el proyecto de procesamiento de imágenes satelitales GOES-19 usando Miniconda, en plataformas **Linux/macOS** y **Windows**.

---

## 🧪 Requisitos Generales

- Tener instalado **Miniconda**: [https://docs.conda.io/en/latest/miniconda.html](https://docs.conda.io/en/latest/miniconda.html)
- Espacio en disco suficiente (\~1 GB para librerías como `cartopy`)

---

## 🐧 Linux / macOS

### `setup_env.sh`

```bash
#!/bin/bash

# Crear entorno con Python 3.10 (puedes ajustar la versión si es necesario)
echo "🛠️ Creando entorno goes_env con Python 3.10..."
conda create -n goes_env python=3.10 -y

# Activar entorno
source $(conda info --base)/etc/profile.d/conda.sh
conda activate goes_env

echo "📦 Instalando dependencias..."
# Instalación de bibliotecas necesarias
conda install -c conda-forge s3fs -y
conda install -c conda-forge xarray -y
conda install -c conda-forge numpy -y
conda install -c conda-forge matplotlib -y
conda install -c conda-forge cartopy -y
conda install -c conda-forge tqdm -y
conda install -c conda-forge schedule -y
conda install -c conda-forge opencv -y  # (opcional si usarás procesamiento visual avanzado)

echo "✅ Entorno y dependencias instaladas."
```

### Otorgar permisos de ejecución

```bash
chmod +x setup_env.sh
```

### Ejecutar

```bash
./setup_env.sh
```

---

## 🪟 Windows

### `setup_env.bat`

```bat
@echo off
REM Crear entorno con Python 3.10
CALL conda create -n goes_env python=3.10 -y

REM Activar entorno
CALL conda activate goes_env

REM Instalar dependencias desde conda-forge
CALL conda install -c conda-forge s3fs -y
CALL conda install -c conda-forge xarray -y
CALL conda install -c conda-forge numpy -y
CALL conda install -c conda-forge matplotlib -y
CALL conda install -c conda-forge cartopy -y
CALL conda install -c conda-forge tqdm -y
CALL conda install -c conda-forge schedule -y
CALL conda install -c conda-forge opencv -y

ECHO ✅ Entorno listo.
PAUSE
```

### Ejecutar (doble clic o desde terminal):

```cmd
setup_env.bat
```

---

## 📎 Notas

| Librería     | Propósito                                            |
| ------------ | ---------------------------------------------------- |
| `s3fs`       | Acceso a buckets públicos de AWS S3                  |
| `xarray`     | Lectura eficiente de archivos .nc multidimensionales |
| `numpy`      | Operaciones matemáticas de bajo nivel                |
| `matplotlib` | Visualización básica de datos en 2D                  |
| `cartopy`    | Proyecciones geográficas y mapas                     |
| `tqdm`       | Barras de progreso en descargas/procesamiento        |
| `schedule`   | Ejecución de tareas periódicas                       |
| `opencv`     | Procesamiento avanzado de imágenes (opcional)        |

---

✅ Una vez configurado el entorno, puedes ejecutar tu `online_m1.py`, `2master_catch_and_run.py`, o cualquier otro script del pipeline sin conflicto de dependencias.

---

© 2025 - GOES-19 Pipeline Installer Setup

