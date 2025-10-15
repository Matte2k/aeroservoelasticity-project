import os
import time

### INPUT ###
airspeed_vec = [146, 147, 148, 149]      # Vettore delle velocità di volo
remove_old_results = False                   # Rimuovere i risultati precedenti


### MAIN ###
start_time = time.time()            # Avvio il cronometro

# Rimuove i risultati precedenti se richiesto
if remove_old_results:
    os.system("rm -rf results")
    os.system("mkdir results")

for curr_airspeed in airspeed_vec:
    # Modifica il file "model/flutter.set" cancellando l'ultima riga e riscrivendola con la velocità corrente
    with open("model/flutter.set", "r") as file:
        lines = file.readlines()
        lines[-1] = f"set: real air_speed = {curr_airspeed};\n"
    with open("model/flutter.set", "w") as file:
        file.writelines(lines)

    # Avvia la simulazione
    os.system(f"mkdir results/{curr_airspeed}")
    os.system(f"mbdyn wing.mbd -o results/{curr_airspeed}")

end_time = time.time()              # Ferma il cronometro
time_cost = end_time - start_time   # Calcola il tempo impiegato

print(f"\nSimulation completed in {time_cost:.3f} seconds")

### END of SCRIPT ###

