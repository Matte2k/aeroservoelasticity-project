
# maybe central node causes problem: CENTRAL

# right connection (clamp-wing)
beam3: GROUND + RIGHT,
    GROUND + RIGHT    , null,
    GROUND + RIGHT + 1, null,
    GROUND + RIGHT + 2, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;

# wing root
beam3: GROUND + RIGHT + 1,
    GROUND + RIGHT + 2, null,
    GROUND + RIGHT + 3, null,
    GROUND + RIGHT + 4, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;

# wing flap 1
beam3: GROUND + RIGHT + 2,
    GROUND + RIGHT + 4, null,
    GROUND + RIGHT + 5, null,
    GROUND + RIGHT + 6, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;

# wing flap 2
beam3: GROUND + RIGHT + 3,
    GROUND + RIGHT + 6, null,
    GROUND + RIGHT + 7, null,
    GROUND + RIGHT + 8, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;

# right connection (wing-nacelle)
beam3: GROUND + RIGHT + 4,
    GROUND + RIGHT + 8, null,
    GROUND + RIGHT + 9, null,
    GROUND + RIGHT + 10, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;


# flap beam
beam3: FLAP + RIGHT + 1,
    FLAP + RIGHT + 1, null,
    FLAP + RIGHT + 2, null,
    FLAP + RIGHT + 3, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;


beam3: FLAP + RIGHT + 2,
    FLAP + RIGHT + 3, null,
    FLAP + RIGHT + 4, null,
    FLAP + RIGHT + 5, null,
    eye,
    linear time variant viscoelastic generic,
	    diag, 
            WING_EA, WING_GAy, WING_GAz, 
            WING_GJ, WING_EJy, WING_EJz,
            const, 1.,
        diag, 0,0,0,
            0, 0*3e-3*WING_GJ, 0,
	    const, 1,
    same,
    same;
