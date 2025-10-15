
import numpy as np
import matplotlib.pyplot as plt
from netCDF4 import Dataset
from scipy.signal import find_peaks

airspeed_vec = [120, 130, 140]
log_dec = False

plt.figure("Node displacement")
for curr_airspeed in airspeed_vec:
    # nc file name and path
    file_nc = f'results/{curr_airspeed}/wing.nc'

    # Open the NetCDF file
    dataset = Dataset(file_nc, mode='r')

    # Forces and moments in the first clamped node (wing root)
    force = dataset.variables['elem.joint.0.F'][:]
    moment = dataset.variables['elem.joint.0.M'][:]
    time = dataset.variables['time'][:]

    # Displacement and rotation of the last tip node
    node_tip = dataset.variables['node.struct.28.X'][:]
    rot_tip = dataset.variables['node.struct.28.Phi'][:]

    dataset.close()

    # Plot
    plt.plot(time, node_tip[:, 2], linewidth=2, label=f'{curr_airspeed} m/s')

plt.xlabel('time [sec]')
plt.ylabel('tip vertical displacement [m]')
plt.legend()


plt.figure(2)
for curr_airspeed in airspeed_vec:
    # nc file name and path
    file_nc = f'results/{curr_airspeed}/wing.nc'

    # Open the NetCDF file
    dataset = Dataset(file_nc, mode='r')

    # Forces and moments in the first clamped node (wing root)
    time = dataset.variables['time'][:]
    aero_cl = dataset.variables['elem.aerodynamic.21.cl_1'][:]

    dataset.close()

    # Plot
    plt.plot(time, aero_cl[:], linewidth=2, label=f'{curr_airspeed} m/s')
plt.xlabel('time [sec]')
plt.ylabel('lift coeff [-]')
plt.legend()


plt.show()


# ### LOG DECREMENT to be fixed ###
# if log_dec:
#     # Identificare i picchi nella risposta
#     i_peaks, _ = find_peaks(node_tip[:, 2])
#     peaks = node_tip[i_peaks,2]

#     # Isolare la parte rilevante della serie di picchi
#     peaks_dec = peaks[1:40]  # MATLAB usa indicizzazione da 1, in Python è da 0
#     peak_indices_dec = i_peaks[1:40]

#     # Calcolare il decremento logaritmico tra picchi consecutivi
#     x1 = peaks_dec[:-1]  # Primo valore
#     x2 = peaks_dec[1:]   # Secondo valore
#     delta = np.log(x1 / x2)
#     delta_mean = np.mean(delta)

#     # Calcolare il rapporto di smorzamento
#     damp_ratio = delta_mean / np.sqrt(4 * np.pi**2 + delta_mean**2)

#     # Plot risultati
#     plt.figure("Log Decrement")
#     plt.grid(True, which='minor', linestyle='--')
#     plt.plot(time, node_tip[:, 2], label='System response', color='blue')
#     plt.plot(time[peak_indices_dec], peaks_dec, 'o-', label='Logarithmic decrement', color='red', linewidth=1.5)
#     plt.xlabel('Time (s)')
#     plt.ylabel('Amplitude')
#     plt.legend()
#     plt.show()