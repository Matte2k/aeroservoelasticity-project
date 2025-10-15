import os
import time

from run_dust import *
from run_mbdyn import *
from run_precice import *

### INPUT ###
airspeed_vec = [150 152 155] #[90, 110, 130, 150, 170]      # Vettore delle velocità di volo
remove_old_results = False                   # Rimuovere i risultati precedenti


### MAIN ###
dt = 0.005                          # Inizializzazione passo temporale
start_time = time.time()            # Avvio il cronometro

# Rimuove i risultati precedenti se richiesto
if remove_old_results:
    os.system("rm -rf structure/results")
    os.system("mkdir structure/results")
    os.system("rm -rf dust/Output")
    os.system("mkdir dust/Output")
    os.system("rm -rf dust/Postpro")
    os.system("mkdir dust/Postpro")

for curr_airspeed in airspeed_vec:
    # Modifica il file "model/flutter.set" cancellando l'ultima riga e riscrivendola con la velocità corrente
    with open("dust/dust.in", "r") as file:
        lines = file.readlines()
        lines[-2] = f"u_inf = (/{curr_airspeed}, 0., 0./);\n"
        lines[-1] = f"basename = ./Output/flutter_{curr_airspeed:.0f}_\n"
    with open("dust/dust.in", "w") as file:
        file.writelines(lines)

    # Avvia la simulazione
    os.system(f"mkdir structure/results/{curr_airspeed}")
    
    path2mbdyn = os.path.join('structure') 
    path2dust = os.path.join('dust')
    path2precice = os.path.join('')
    mbdyn_model = 'wing.mbd'

    class default():
        def __init__(self):
            # Define common files
            self.dust_pre_input = 'dust_pre.in'
            self.dust_input = 'dust.in'
            self.dust_post = 'dust_post.in' 
            
    d = default()
    # cleanup previous .log and cached files
    cleanup(path2mbdyn,path2dust,path2precice) 
    path = setup_socket() 
    run_dust_pre(path2dust, d)
    run_dust(path2dust, d) 
    run_mbdyn(mbdyn_model, 'Output', path2mbdyn, 1) 
    run_precice(path, dt, path2mbdyn) 

    os.system(f"mv structure/Output.log structure/results/{curr_airspeed}")
    os.system(f"mv structure/Output.nc structure/results/{curr_airspeed}")
    os.system(f"mv structure/Output.out structure/results/{curr_airspeed}")

end_time = time.time()              # Ferma il cronometro
time_cost = end_time - start_time   # Calcola il tempo impiegato

print(f"\nSimulation completed in {time_cost:.3f} seconds")

### END of SCRIPT ###

