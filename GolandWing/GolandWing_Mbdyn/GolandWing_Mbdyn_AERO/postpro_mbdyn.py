
import numpy as np
import matplotlib.pyplot as plt
from netCDF4 import Dataset
from scipy.signal import find_peaks

### INPUTS ###
airspeed_vec = [130, 135, 140]#[120,125,130,131,132,133,134,135,136,137,138,139,140]
log_dec      = True
plot_log_dec = True

# Plot settings
height = 6.5/2.54   # height in cm / 2.54 cm/inch
width  = 14/2.54    # width in cm / 2.54 cm/inch
resolution = 200    # dpi
save_fig = True

### MAIN ###
# Figure for node displacement initialization
plt.figure("Node displacement", figsize=(width, height), dpi=resolution)
ax1 = plt.gca()
#ax1.axhline(y=0, color='black', linestyle='--', linewidth=1)

# Figure for node displacement initialization
plt.figure("Joint rotation", figsize=(width, height), dpi=resolution)
ax3 = plt.gca()
ax3.axhline(y=0, color='black', linestyle='--', linewidth=1)

# Variables for log decrement
if log_dec:
    damp_ratio = np.zeros(len(airspeed_vec))
    frequency  = np.zeros(len(airspeed_vec))
    i = 0

    plt.figure("Damping ratio", figsize=(width, height), dpi=resolution)
    ax2 = plt.gca()
    ax2.axhline(y=0, color='black', linestyle='--', linewidth=1)

    plt.figure("Mode frequency", figsize=(width, height), dpi=resolution)
    ax3 = plt.gca()
    
# Postprocess loop over airspeeds
for curr_airspeed in airspeed_vec:
    # nc file name and path
    file_nc = f'results/{curr_airspeed}/wing.nc'

    # Open the NetCDF file
    dataset = Dataset(file_nc, mode='r')

    # Forces and moments in the first clamped node (wing root)
    force  = dataset.variables['elem.joint.0.F'][:]
    moment = dataset.variables['elem.joint.0.M'][:]
    time = dataset.variables['time'][:]

    # Displacement and rotation of the last tip node
    node_tip = dataset.variables['node.struct.8.X'][:]
    rot_tip  = dataset.variables['node.struct.8.Phi'][:]

    if log_dec:
        # Peak identification
        i_peaks, _ = find_peaks(node_tip[:, 2])
        peaks = node_tip[i_peaks,2]

        # Sorting only meaningfull peaks
        peaks_dec = peaks[5:]               # manually tuned
        peak_indices_dec = i_peaks[5:]
        peak_time = time[peak_indices_dec]

        # Compute frequecy
        t1 = peak_time[:-1]                 # first value
        t2 = peak_time[1:]                  # second value
        period = t2 - t1
        period_mean = np.mean(period)
        frequency[i] = 1 / period_mean

        # Compute logaritmic decrement
        x1 = peaks_dec[:-1]                 # first value
        x2 = peaks_dec[1:]                  # second value
        delta = np.log(x1 / x2)
        delta_mean = np.mean(delta)      

        # Compute damping ratio
        damp_ratio[i] = delta_mean / np.sqrt(4 * np.pi**2 + delta_mean**2)
        i += 1

        # Plot log decrement curve
        if plot_log_dec:
            plt.figure(f'Log Decrement {curr_airspeed}', figsize=(width, height), dpi=resolution)
            plt.grid(True, which='both', linestyle='--')
            plt.axhline(y=0, color='black', linestyle='--', linewidth=1)
            plt.plot(time, node_tip[:, 2], label='System response', color='blue')
            plt.plot(time[peak_indices_dec], peaks_dec, 'o-', label='Logarithmic decrement', color='red', linewidth=1.5)
            plt.title(f'Damping of mode {frequency[i-1]:.3f}Hz')
            plt.xlabel('Time [sec]')
            plt.ylabel('Amplitude [m]')
            plt.legend()
            if save_fig:
                plt.savefig(f'figures/log_dec_{curr_airspeed}.png', dpi=resolution, bbox_inches='tight')

    # Close the NetCDF file
    dataset.close()

    # Plot displacement of the tip node
    ax1.plot(time, node_tip[:, 2], linewidth=2, label=f'{curr_airspeed} m/s')


# Wing tip displacement plot settings
ax1.set_title('Tip vertical displacement')
ax1.set_xlabel('Time [sec]')
ax1.set_ylabel('Amplitude [m]')
ax1.grid(True, which='both', linestyle='--')
ax1.legend()

# Damping ratio plot settings
if log_dec:
    ax2.set_title('Modes damping ratio')
    ax2.plot(airspeed_vec, damp_ratio, 'o-', color='red', linewidth=1.5)
    ax2.grid(True, which='both', linestyle='--')
    ax2.set_xlabel('Air speed [m/s]')
    ax2.set_ylabel('Damping ratio [-]')

# Frequency plot settings
if log_dec:
    ax3.set_title('Modes frequency')
    ax3.plot(airspeed_vec, frequency, 'o-', color='red', linewidth=1.5)
    ax3.grid(True, which='both', linestyle='--')
    ax3.set_xlabel('Air speed [m/s]')
    ax3.set_ylabel('Frequency [Hz]')
   
if save_fig:
    plt.figure("Node displacement")
    plt.savefig('figures/node_displacement.png', dpi=resolution, bbox_inches='tight')
    plt.figure("Joint rotation")
    plt.savefig('figures/joint_rotation.png', dpi=resolution, bbox_inches='tight')
    if log_dec:
        plt.figure("Damping ratio")
        plt.savefig('figures/damping_ratio.png', dpi=resolution, bbox_inches='tight')
        plt.figure("Mode frequency")
        plt.savefig('figures/mode_frequency.png', dpi=resolution, bbox_inches='tight')

plt.show()

### END of SCRIPT ###