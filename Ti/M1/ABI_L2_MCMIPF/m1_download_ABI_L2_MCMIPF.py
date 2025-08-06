import s3fs
import os

def tarea_descargarNuevoNC_ABI_L2_MCMIPF(ruta_completa):
    print(f"⬇️ Descargando archivo desde ruta completa:\n{ruta_completa}")

    nombre_archivo = os.path.basename(ruta_completa)

    # Directorio de destino (subcarpeta 'archivos_nc' dentro de la misma carpeta)
    destino_dir = os.path.join(os.path.dirname(__file__), "archivos_nc")
    os.makedirs(destino_dir, exist_ok=True)

    destino_local = os.path.join(destino_dir, nombre_archivo)

    # Evitar sobrescribir si ya existe
    if os.path.exists(destino_local):
        print(f"Ya existe localmente: {destino_local}")
        return destino_local

    # Conectar al bucket y descargar directamente
    try:
        fs = s3fs.S3FileSystem(anon=True)
        fs.get(ruta_completa, destino_local)
        print(f"Archivo guardado en: {destino_local}")
        return destino_local
    except Exception as e:
        print("Error al descargar:", e)
        return None

# Prueba directa (solo si corres este archivo directamente)
if __name__ == "__main__":
    ruta_ejemplo = "noaa-goes19/ABI-L2-MCMIPF/2025/217/18/OR_ABI-L2-MCMIPF-M6_G19_s20252171800203_e20252171809517_c20252171809584.nc"
    tarea_descargarNuevoNC_ABI_L2_MCMIPF(ruta_ejemplo)
