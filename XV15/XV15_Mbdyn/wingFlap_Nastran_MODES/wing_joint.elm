# === CLAMP WING TO THE GROUND (equivalent ways) ===
# using clamped joint
#joint: GROUND, clamp, GROUND + RIGHT, node, node;   # BROKEN???

# using total pin
joint: GROUND, total pin joint,
    GROUND + RIGHT,
        position, reference, GROUND, null, 
        position orientation, reference, GROUND, eye,
        rotation orientation, reference, GROUND, eye,
    #FUSELAGE,
        position, reference, GROUND, null,
        position orientation, reference, GROUND, eye,
        rotation orientation, reference, GROUND, eye,
    position constraint,
        1,
        1,
        1,
    null,
    orientation constraint,
        1,  # roll d.o.f.
        1,
        1,
        null;


# === ADD FLAP HINGE ===
# flap right
joint: FLAP + 1, total joint,
    GROUND + RIGHT + 6,
        position, reference, node, 0.0, 0.0, 0.0,
        position orientation, reference, node, eye,
        rotation orientation, reference, node, eye,
    FLAP + RIGHT + 3,
        position, reference, other node, 0.0, 0.0, 0.0,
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
        1,
        null;


# flap stiffness on X
joint: FLAP + 2, deformable hinge,
    GROUND + RIGHT + 6,
        position, reference, node, 0.0, 0.0, 0.0,
    FLAP + RIGHT + 3,
        position, reference, other node, 0.0, 0.0, 0.0,
    linear elastic, FLAP_KactX;     # actuator stiffness    
    #linear elastic, 1.0;            # no stiffness


