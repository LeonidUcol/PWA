import datetime
import s3fs
import json
import os 


# Siempre guarda y busca el archivo en la misma carpeta del script
u_detectado_json_path = os.path.join(os.path.dirname(__file__), "ultimo_detectado.json")

# Crear archivo en blanco si no existe
if not os.path.exists(u_detectado_json_path):
    with open(u_detectado_json_path, "w") as f:
        json.dump({"nombre_nc": ""}, f, indent=4)


def detecting_nc():
    # crea una conexión al sistema de almacenamiento S3 de Amazon
    # anon=True: usuario anónimo
    # use_listings_cache=False: no guarde copia temporal solo ver lo más reciente, sin cache
    fs = s3fs.S3FileSystem(anon=True, use_listings_cache=False)
    
    hoy = datetime.datetime.utcnow() # obtenemos informacion del día de hoy
    anio = hoy.strftime('%Y') # year
    doy = hoy.strftime('%j') # dia juliano
    producto = "ABI-L2-MCMIPF" # Producto GOES-19 que estás usando
    base_path = f'{producto}/{anio}/{doy}/' #  es la ruta dentro de ese disco
    # Ejem Resultado: ABI-L2-MCMIPF/2025/216/

    try:
        # lista el contenido dentro de una carpeta remota específica
        bucket = "noaa-goes19" # nombre del bucket
        carpetas_horas = fs.ls(f"{bucket}/{base_path}")
        #print ("exito listando el dia")
    except FileNotFoundError:
        return "m1_detection_ABI_L2_MCMIPF: Carpeta del día no encontrada"

    # vamos a ubicar el ultimo archivo .nc
    archivos_nc = []
    for carpeta in sorted(carpetas_horas):
        archivos = fs.ls(carpeta)
        archivos_nc.extend([f for f in archivos if f.endswith(".nc")])

    ultimo = sorted(archivos_nc)[-1]
    # noaa-goes19/ABI-L2-MCMIPF/2025/216/23/OR_ABI-L2-MCMIPF-M6_G19_s20252162330222_e20252162339542_c20252162340000.nc
    nombre_nc = ultimo.split('/')[-1]
    # OR_ABI-L2-MCMIPF-M6_G19_s20252162330222_e20252162339542_c20252162340000.nc
 
    # Guarda como JSON
    #datos_archivo = {
    #    "nombre_nc": nombre_nc
    #}
    #with open("ultimo_detectado.json", "w") as f:
    #    json.dump(datos_archivo, f, indent=4)

    # consultamos registro
    with open(u_detectado_json_path, "r") as f:
        ultimo_registrado = ""
        ultimo_registrado = json.load(f)
        #print ("consultamos ultimo_registrado")
        #print ("ultimo registrado: ", ultimo_registrado["nombre_nc"])
        #print ("ultimo detectado: ", nombre_nc)

    # vamos a comparar ultimo detectado online con registro
    if ultimo_registrado["nombre_nc"] == nombre_nc:
        return "sin .nc nuevo en ABI_L2_MCMIPF"
    else:
        # vamos a registrar el ultimo
        with open(u_detectado_json_path, "w") as f:
            json.dump({"nombre_nc": nombre_nc}, f, indent=4)
        return ultimo
    

if __name__ == "__main__":
    detecting_nc()
