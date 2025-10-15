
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
    reference, node, 0., -WING_off_M, 0.,   # c.m. offset 3
    diag, 0., 0., 0.;                       # inertia tensor 3

# wing flap
body: GROUND + RIGHT + 5, GROUND + RIGHT + 5,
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

body: GROUND + RIGHT + 6, GROUND + RIGHT + 6,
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

body: GROUND + RIGHT + 7, GROUND + RIGHT + 7,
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

body: GROUND + RIGHT + 8, GROUND + RIGHT + 8,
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

