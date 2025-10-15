
body: 2*curr_elem-1, 2*curr_elem-1,                           # BODY_LABEL, NODE_LABEL,
  (dL/2.)*m,                                                  # mass 
  reference, node, Off_CG, 0.0, 0.0,                          # c.m. offset wrt NODE_LABEL reference
  diag, 1./12.*(dL/2.)^3*m, (dL/2.)*j, 1./12.*(dL/2.)^3*m;    # inertia tensor 

body: 2*curr_elem, 2*curr_elem,
  (dL/2.)*m,
  reference, node, Off_CG, 0.0, 0.0,
  diag,  1./12.*(dL/2.)^3*m, (dL/2.)*j, 1./12.*(dL/2.)^3*m;

beam3: curr_elem,                                   # BEAM_LABEL
  2*curr_elem-2, null,                              # NODE_LABEL1
  2*curr_elem-1, null,                              # NODE_LABEL2
  2*curr_elem  , null,                              # NODE_LABEL3
  eye,                                              # orientation
  linear time variant viscoelastic generic,         # constitutive law NODE1
	diag,                                             # matrix of the constitutive law NODE1
            EA, GAy, GAz,                           #   futher explanation in mbdyn-input.pdf 
            EJx, GJ, EJz,
            const, 1.,
    diag, 0,0,0,
          0, 0*3e-3*GJ, 0,
	    
	const, 1,
            #ramp, -2.5 , 0.0, 0.4, 1.,
  same,                                             # constitutive law NODE2 same as NODE1
  same;                                             # constitutive law NODE3 same as NODE1


#aerodynamic beam3: curr_elem, curr_elem,            # AERO_LABEL, BEAM_LABEL   ?? to be confirmed ??
#  reference, node, Off_CA, 0.0, 0.0,                # c.a. offset wrt NODE1 reference of the beam
#  1, -1, 0, 0,                                      # orientation matrix for NODE1 defined using
#  2,  0, 0, 1,                                      # vecotr 1 and 2
#  reference, node, Off_CA, 0.0, 0.0,                # c.a. offset wrt NODE2 reference of the beam
#  1, -1, 0, 0,                                      # orientation matrix for NODE2 defined using
#  2,  0, 0, 1,                                      # vecotr 1 and 2
#  reference, node, Off_CA, 0.0, 0.0,                # c.a. offset wrt NODE3 reference of the beam
#  1, -1, 0, 0,                                      # orientation matrix for NODE3 defined using
#  2,  0, 0, 1,                                      # vecotr 1 and 2 
#  const,  Chord,               # chord
#  const,  0.0,                 # AC offset
#  const, -Chord/2,             # collocation point
#  const,  0.0,                 # twist
#  5,                           # integration_points (?)
#  theodorsen, c81, naca0012,   # where to find airfoil_data
#  jacobian, yes;               # gauss points and c81 table