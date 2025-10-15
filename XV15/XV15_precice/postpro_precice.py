
import numpy as np
import matplotlib.pyplot as plt
from netCDF4 import Dataset
from scipy.signal import find_peaks

### INPUTS ###
airspeed_vec = [130, 140, 143, 144, 145, 146, 150, 170]#[120,125,130,131,132,133,134,135,136,137,138,139,140]
log_dec      = False
plot_log_dec = False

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
ax2 = plt.gca()
ax2.axhline(y=0, color='black', linestyle='--', linewidth=1)

   
# Postprocess loop over airspeeds
for curr_airspeed in airspeed_vec:
    # nc file name and path
    file_nc = f'structure/results/{curr_airspeed}/Output.nc'

    # Open the NetCDF file
    dataset = Dataset(file_nc, mode='r')

    # Forces and moments in the first clamped node (wing root)
    force  = dataset.variables['elem.joint.0.F'][:]
    moment = dataset.variables['elem.joint.0.M'][:]
    time = dataset.variables['time'][:]

    # Displacement and rotation of the last tip node
    node_tip = dataset.variables['node.struct.23.X'][:]
    rot_tip  = dataset.variables['node.struct.23.Phi'][:]
    ail_rot  = dataset.variables['elem.joint.203.Phi'][:]

    # Close the NetCDF file
    dataset.close()

    # Plot displacement of the tip node
    ax1.plot(time, node_tip[:, 2], linewidth=2, label=f'{curr_airspeed} m/s')
    ax2.plot(time, ail_rot[:, 0], linewidth=2, label=f'{curr_airspeed} m/s')

# Wing tip displacement plot settings
ax1.set_title('Tip vertical displacement')
ax1.set_xlabel('Time [sec]')
ax1.set_ylabel('Amplitude [m]')
ax1.grid(True, which='both', linestyle='--')
ax1.legend()

# Aileron rotation plot settings
ax2.set_title('Aileron rotation')
ax2.set_xlabel('Time [sec]')
ax2.set_ylabel('Amplitude [rad]')
ax2.grid(True, which='both', linestyle='--')
ax2.legend()

   
if save_fig:
    plt.figure("Node displacement")
    plt.savefig('figures/node_displacement.png', dpi=resolution, bbox_inches='tight')
    plt.figure("Joint rotation")
    plt.savefig('figures/joint_rotation.png', dpi=resolution, bbox_inches='tight')

plt.show()

### END of SCRIPT ###