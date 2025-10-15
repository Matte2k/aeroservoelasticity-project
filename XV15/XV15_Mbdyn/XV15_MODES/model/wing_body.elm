# wing root
body: GROUND + RIGHT + 2, GROUND + RIGHT + 2,   # BODY_LABEL, NODE_LABEL
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M, 0.,   # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 3, GROUND + RIGHT + 3,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M, 0.,   # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 4, GROUND + RIGHT + 4,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M/2, 0., # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 5, GROUND + RIGHT + 5,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M/2, 0., # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 6, GROUND + RIGHT + 6,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M/2, 0., # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 7, GROUND + RIGHT + 7,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M/2, 0., # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

body: GROUND + RIGHT + 8, GROUND + RIGHT + 8,
    condense, 3,
    WING_m,                                 # mass 1 (mid)
    reference, node, 0., 0., 0.,            # c.m. offset 1
    diag, 0., 0., 0.,                       # inertia tensor 1
    WING_m,                                 # mass 2 (front)
    reference, node, 0., WING_off_M, 0.,    # c.m. offset 2
    diag, 0., 0., 0.,                       # inertia tensor 2
    WING_m,                                 # mass 3 (back)
    reference, node, 0., -WING_off_M/2, 0., # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3


# flap
body: FLAP + RIGHT + 1, FLAP + RIGHT + 1, 
    FLAP_m, 
    reference, node, 0.0, -WING_off_M/2, 0.0, 
    diag, 0.0, 0.0, 0.0; 

body: FLAP + RIGHT + 2, FLAP + RIGHT + 2, 
    FLAP_m, 
    reference, node, 0.0, -WING_off_M/2, 0.0, 
    diag, 0.0, 0.0, 0.0; 

body: FLAP + RIGHT + 3, FLAP + RIGHT + 3, 
    FLAP_m, 
    reference, node, 0.0, -WING_off_M/2, 0.0, 
    diag, 0.0, 0.0, 0.0; 

body: FLAP + RIGHT + 4, FLAP + RIGHT + 4, 
    FLAP_m, 
    reference, node, 0.0, -WING_off_M/2, 0.0, 
    diag, 0.0, 0.0, 0.0; 

body: FLAP + RIGHT + 5, FLAP + RIGHT + 5, 
    FLAP_m, 
    reference, node, 0.0, -WING_off_M/2, 0.0, 
    diag, 0.0, 0.0, 0.0; 


# nacelle beam
body: NACELLE + 1, NACELLE + 1,
    NACELLE_M,
    reference, node,  0.0, 0.0, 0.0,
    diag, 0.0, 0.0, 0.0; 

body: NACELLE + 2, NACELLE + 2,
    0.0,
    reference, node,  0.0, 0.0, 0.0,
    diag, 0.0, 0.0, 0.0; 
    
body: NACELLE + 3, NACELLE + 3,
    0.0,
    reference, node,  0.0, 0.0, 0.0,
    diag, 0.0, 0.0, 0.0; 
