# === CLAMP WING TO THE GROUND (equivalent ways) ===
# using clamped joint
joint: GROUND, clamp, GROUND + RIGHT, node, node;    # middle node


# === ADD FLAP HINGE ===
# flap right
driven: FLAP + 1, string, "(Time < 3.0)";
joint:  FLAP + 1, total joint,
    GROUND + RIGHT + 6,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        position orientation, reference, FLAP + RIGHT, eye,
        rotation orientation, reference, FLAP + RIGHT, eye,
    FLAP + RIGHT + 3,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        position orientation, reference, FLAP + RIGHT, eye,
        rotation orientation, reference, FLAP + RIGHT, eye,
    position constraint,
        1,  
        1,
        1,
        null,
    orientation constraint,
        1,
        1,
        1,
        null;

driven: FLAP + 3, string, "(Time >= 3.0)";
joint:  FLAP + 3, total joint,
    GROUND + RIGHT + 6,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        position orientation, reference, FLAP + RIGHT, eye,
        rotation orientation, reference, FLAP + RIGHT, eye,
    FLAP + RIGHT + 3,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        position orientation, reference, FLAP + RIGHT, eye,
        rotation orientation, reference, FLAP + RIGHT, eye,
    position constraint,
        1,  
        1,
        1,
        null,
    orientation constraint,
        0,
        1,
        1,
        null;
    # Aileron start fixed and then becomes free after 2 seconds


# flap stiffness on X
set: const integer actStiffness = 2;
drive caller: actStiffness,
    cosine, 4.0, pi/0.5, -0.5, half, 1;
    
joint: FLAP + 2, deformable hinge,
    GROUND + RIGHT + 6,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        orientation, reference, FLAP + RIGHT, eye,
    FLAP + RIGHT + 3,
        position, reference, FLAP + RIGHT, 0.0, 0.0, 0.0,
        orientation, reference, FLAP + RIGHT, eye,
    linear time variant viscoelastic generic,
        diag, FLAP_KactX, 0., 0.,
        #const, 1.,
        reference, actStiffness,
        proportional, 0.0,
        const, 1.;
        #reference, actStiffness;
    # Aileron hinge stiffness start equal to FLAP_KactX and then becomes 0 after 2.5 seconds


# === ADD NACELLE HINGE ===
# nacelle connection on Y
joint: NACELLE + 1, total joint,
    GROUND + RIGHT + 10, 
        position, reference, node, null,
        position orientation, reference, node, eye,
        rotation orientation, reference, node, eye,
    NACELLE + 2,
        position, reference, other node, null,
        position orientation, reference, other node, eye,
        rotation orientation, reference, other node, eye,
    position constraint,
        1,  
        1,
        1,
        null,
    orientation constraint,
        0,
        1,
        0,
        null;

# nacelle stiffness on X
joint: NACELLE + 2, deformable hinge,
    GROUND + RIGHT + 10,
        position, reference, node, null,
        orientation, reference, node, eye,
    NACELLE + 2,
        position, reference, other node, null,
        orientation, reference, other node, eye,
    #linear elastic generic, eye; 
    linear elastic generic, diag, NACELLE_KactX, 1.0, NACELLE_KactZ;
