import numpy as np
import matplotlib.pyplot as plt

def plot_airfoil(filename):
    with open(filename, 'r') as file:
        lines = file.readlines()
    
    # Ignora la prima riga (nome del profilo) e leggi i dati
    data = np.loadtxt(lines[1:])
    x, y = data[:, 0], data[:, 1]
    
    # Plot del profilo alare
    plt.figure(figsize=(8, 4))
    plt.plot(x, y, marker='o', linestyle='-', markersize=3, label=filename)
    plt.axis('equal')
    plt.xlabel('x')
    plt.ylabel('y')
    plt.title('Airfoil Profile')
    plt.legend()
    plt.grid()
    plt.show()

# Esempio di utilizzo
plot_airfoil('naca0012_flapTE.dat')
