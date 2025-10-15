
import numpy as np
import matplotlib.pyplot as plt
from netCDF4 import Dataset
from scipy.signal import find_peaks

### INPUTS ###
airspeed_vec_precice = [120,140,150,151,152,153,154,155,156,157,158,159,160]
airspeed_vec_mbdyn = [120,125,130,131,132,133,134,135,136,137,138,139,140]

# Plot settings
height = 6.5/2.54   # height in cm / 2.54 cm/inch
width  = 14/2.54    # width in cm / 2.54 cm/inch
resolution = 200    # dpi
save_fig = True

### MAIN ###

# Variables for log decrement
damp_ratio_precice = np.zeros(len(airspeed_vec_precice))
frequency_precice  = np.zeros(len(airspeed_vec_precice))

damp_ratio_mbdyn = np.zeros(len(airspeed_vec_mbdyn))
frequency_mbdyn  = np.zeros(len(airspeed_vec_mbdyn))
i = 0

plt.figure("Damping ratio", figsize=(width, height), dpi=resolution)
ax2 = plt.gca()
ax2.axhline(y=0, color='black', linestyle='--', linewidth=1)

plt.figure("Mode frequency", figsize=(width, height), dpi=resolution)
ax3 = plt.gca()
    
# Postprocess loop over airspeeds
for curr_airspeed_precice in airspeed_vec_precice:
    # nc file name and path
    file_nc_precice = f'GolandWing_precice/structure/results/{curr_airspeed_precice}/Output.nc'

    # Open the NetCDF file
    dataset_precice = Dataset(file_nc_precice, mode='r')

    # Forces and moments in the first clamped node (wing root)
    time_precice = dataset_precice.variables['time'][:]

    # Displacement and rotation of the last tip node
    node_tip_precice = dataset_precice.variables['node.struct.8.X'][:]

    # Peak identification
    i_peaks_precice, _ = find_peaks(node_tip_precice[:, 2])
    peaks_precice = node_tip_precice[i_peaks_precice,2]

    # Sorting only meaningfull peaks
    peaks_dec_precice = peaks_precice[5:]               # manually tuned
    peak_indices_dec_precice = i_peaks_precice[5:]
    peak_time_precice = time_precice[peak_indices_dec_precice]

    # Compute frequecy
    t1_precice = peak_time_precice[:-1]                 # first value
    t2_precice = peak_time_precice[1:]                  # second value
    period_precice = t2_precice - t1_precice
    period_mean_precice = np.mean(period_precice)
    frequency_precice[i] = 1 / period_mean_precice

    # Compute logaritmic decrement
    x1_precice = peaks_dec_precice[:-1]                 # first value
    x2_precice = peaks_dec_precice[1:]                  # second value
    delta_precice = np.log(x1_precice / x2_precice)
    delta_mean_precice = np.mean(delta_precice)      

    # Compute damping ratio
    damp_ratio_precice[i] = delta_mean_precice / np.sqrt(4 * np.pi**2 + delta_mean_precice**2)
    i += 1

    # Close the NetCDF file
    dataset_precice.close()

# Postprocess loop over airspeeds
i = 0
for curr_airspeed_mbdyn in airspeed_vec_mbdyn:
    # nc file name and path
    file_nc_mbdyn = f'GolandWing_mbdyn/GolandWing_Mbdyn_AERO/results/{curr_airspeed_mbdyn}/wing.nc'

    # Open the NetCDF file
    dataset_mbdyn = Dataset(file_nc_mbdyn, mode='r')

    # Forces and moments in the first clamped node (wing root)
    time_mbdyn = dataset_mbdyn.variables['time'][:]

    # Displacement and rotation of the last tip node
    node_tip_mbdyn = dataset_mbdyn.variables['node.struct.8.X'][:]

    # Peak identification
    i_peaks_mbdyn, _ = find_peaks(node_tip_mbdyn[:, 2])
    peaks_mbdyn = node_tip_mbdyn[i_peaks_mbdyn,2]

    # Sorting only meaningfull peaks
    peaks_dec_mbdyn = peaks_mbdyn[5:]               # manually tuned
    peak_indices_dec_mbdyn = i_peaks_mbdyn[5:]
    peak_time_mbdyn = time_mbdyn[peak_indices_dec_mbdyn]

    # Compute frequecy
    t1_mbdyn = peak_time_mbdyn[:-1]                 # first value
    t2_mbdyn = peak_time_mbdyn[1:]                  # second value
    period_mbdyn = t2_mbdyn - t1_mbdyn
    period_mean_mbdyn = np.mean(period_mbdyn)
    frequency_mbdyn[i] = 1 / period_mean_mbdyn

    # Compute logaritmic decrement
    x1_mbdyn = peaks_dec_mbdyn[:-1]                 # first value
    x2_mbdyn = peaks_dec_mbdyn[1:]                  # second value
    delta_mbdyn = np.log(x1_mbdyn / x2_mbdyn)
    delta_mean_mbdyn = np.mean(delta_mbdyn)      

    # Compute damping ratio
    damp_ratio_mbdyn[i] = delta_mean_mbdyn / np.sqrt(4 * np.pi**2 + delta_mean_mbdyn**2)
    i += 1

    # Close the NetCDF file
    dataset_mbdyn.close()



# Damping ratio plot settings
ax2.set_title('Modes damping ratio')
ax2.plot(airspeed_vec_mbdyn, damp_ratio_mbdyn, 'o-', color='blue', linewidth=1.5, label='MBDyn')
ax2.plot(airspeed_vec_precice, damp_ratio_precice, 'o-', color='red', linewidth=1.5, label='DUST')
ax2.grid(True, which='both', linestyle='--')
ax2.set_xlabel('Air speed [m/s]')
ax2.set_ylabel('Damping ratio [-]')
ax2.legend(loc='upper right')

# Frequency plot settings
ax3.set_title('Modes frequency')
ax3.plot(airspeed_vec_mbdyn, frequency_mbdyn, 'o-', color='blue', linewidth=1.5, label='MBDyn')
ax3.plot(airspeed_vec_precice, frequency_precice, 'o-', color='red', linewidth=1.5, label='DUST')
ax3.grid(True, which='both', linestyle='--')
ax3.set_xlabel('Air speed [m/s]')
ax3.set_ylabel('Frequency [Hz]')
ax3.legend(loc='upper right')
   
if save_fig:
    plt.figure("Damping ratio")
    plt.savefig('damping_ratio.png', dpi=resolution, bbox_inches='tight')
    plt.figure("Mode frequency")
    plt.savefig('mode_frequency.png', dpi=resolution, bbox_inches='tight')

plt.show()

### END of SCRIPT ###