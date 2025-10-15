# right connection (clamp-wing)
# NONE

# wing root
aerodynamic beam3: GROUND + RIGHT + 1, GROUND + RIGHT + 1,
  reference, node, 0.0, 0.40005, 0.0,                # c.a. offset wrt NODE1 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.40005, 0.0,                # c.a. offset wrt NODE2 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.40005, 0.0,                # c.a. offset wrt NODE3 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  const,  1.6002,              # chord
  const,  0.0,                 # AC offset
  const,  -1.6002/2,            # collocation point
  const,  0.0,                 # twist
  5,                           # integration_points (?)
  theodorsen, c81, naca0012,   # where to find airfoil_data
  unsteady, bielawa,
  jacobian, yes;               # gauss points and c81 table


# wing flap 1
aerodynamic beam3: GROUND + RIGHT + 2, GROUND + RIGHT + 2,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE1 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE2 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE3 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  const,  1.202639,            # chord
  const,  0.0,                 # AC offset
  const, -1.202639/2,          # collocation point
  const,  0.0,                 # twist
  5,                           # integration_points (?)
  theodorsen, c81, naca0012,   # where to find airfoil_data
  unsteady, bielawa,
  jacobian, yes;               # gauss points and c81 table
  
# wing flap 2
aerodynamic beam3: GROUND + RIGHT + 3, GROUND + RIGHT + 3,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE1 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE2 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, 0.5000625, 0.0,                # c.a. offset wrt NODE3 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  const,  1.202639,            # chord
  const,  0.0,                 # AC offset
  const, -1.202639/2,          # collocation point
  const,  0.0,                 # twist
  5,                           # integration_points (?)
  theodorsen, c81, naca0012,   # where to find airfoil_data
  unsteady, bielawa,
  jacobian, yes;               # gauss points and c81 table

# right connection (wing-nacelle)
# NONE

# flap beam
aerodynamic beam3: FLAP + RIGHT + 1, FLAP + RIGHT + 1,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE1 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE2 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE3 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  const,  0.397561,            # chord
  const,  0.0,                 # AC offset
  const, -0.397561/2,          # collocation point
  const,  0.0,                 # twist
  5,                           # integration_points (?)
  theodorsen, c81, naca0012,   # where to find airfoil_data
  unsteady, bielawa,
  jacobian, yes;               # gauss points and c81 table

aerodynamic beam3: FLAP + RIGHT + 2, FLAP + RIGHT + 2,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE1 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE2 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  reference, node, 0.0, -0.1000125, 0.0,                # c.a. offset wrt NODE3 reference of the beam
  reference, node, 1, 0., 1., 0., 3, 1., 0., 0.,
  const,  0.397561,            # chord
  const,  0.0,                 # AC offset
  const, -0.397561/2,          # collocation point
  const,  0.0,                 # twist
  5,                           # integration_points (?)
  theodorsen, c81, naca0012,   # where to find airfoil_data
  unsteady, bielawa,
  jacobian, yes;               # gauss points and c81 table

# nacelle beam
# NONE