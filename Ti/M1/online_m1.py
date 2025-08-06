import schedule
import threading
import time
import subprocess
from ABI_L2_MCMIPF import m1_detection_ABI_L2_MCMIPF
from ABI_L2_MCMIPF import m1_download_ABI_L2_MCMIPF


# Tarea detectarNuevoNC_ABI_L2_MCMIPF: cada 10 minutos
def tarea_detectarNuevoNC_ABI_L2_MCMIPF():
    def run():
        try:
            respuestaNC_ABI_L2_MCMIPF = m1_detection_ABI_L2_MCMIPF.detecting_nc()  # Llama a la función y captura el return
            print("Script m1_detection_ABI_L2_MCMIPF ejecutado")
            if respuestaNC_ABI_L2_MCMIPF and respuestaNC_ABI_L2_MCMIPF != "sin .nc nuevo en ABI_L2_MCMIPF":
                #if respuestaNC_ABI_L2_MCMIPF.startswith("noaa-goes19/"):
                #    respuestaNC_ABI_L2_MCMIPF = respuestaNC_ABI_L2_MCMIPF.replace("noaa-goes19/", "") # eliminamos el inicio de la ruta
                print("Nuevo archivo detectado:", respuestaNC_ABI_L2_MCMIPF)
                m1_download_ABI_L2_MCMIPF.tarea_descargarNuevoNC_ABI_L2_MCMIPF(respuestaNC_ABI_L2_MCMIPF)  # llama al downloader
            else:
                print("No hay archivo nuevo")

        except subprocess.CalledProcessError as e:
            print("Error ejecutando script m1_detection_ABI_L2_MCMIPF")
            print("STDERR:", e.stderr)
            print("STDOUT:", e.stdout)

            print("Error ejecutando script detection_ABI_L2_MCMIPF")
        except Exception as ex:
            print("Error general en tarea")
            print("Detalle del error:", ex)

        print("✅ Tarea principal completada")
    threading.Thread(target=run).start()

# Tarea auxiliar: cada 3 minutos
#def tarea_auxiliar():
#    def run():
#        print("🕒 Ejecutando tarea auxiliar (cada 3 min)")
#        logging.info("Tarea auxiliar iniciada")
#        time.sleep(2)  # Simula una tarea rápida
#        logging.info("Tarea auxiliar finalizada")
#        print("✅ Tarea auxiliar completada")
#    threading.Thread(target=run).start()

# Ejecutar inmediatamente al iniciar
print("Servicio online_m1 iniciado. Presiona Ctrl+C para salir.")
tarea_detectarNuevoNC_ABI_L2_MCMIPF()

# Programar tareas
schedule.every(1).minutes.do(tarea_detectarNuevoNC_ABI_L2_MCMIPF)
#schedule.every(1).minutes.do(tarea_auxiliar)

# Bucle infinito
while True:
    schedule.run_pending()
    time.sleep(1)
