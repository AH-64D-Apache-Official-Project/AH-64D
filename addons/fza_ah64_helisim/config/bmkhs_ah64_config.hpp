//AH-64D HeliSim configuration.
//Split along system/component lines; Core reads this class.

class BMKHS_HeliSim {
    //Model the aircraft's systems (electrical, APU, hydraulics, drivetrain).
    //Off means vanilla behaviour and Core's optional-input defaults.
    useSystems = 1;

    //Core turns and moves the aircraft itself in flight, from its own forces and inertia[] (helisim_mass.hpp).
    //Off means Arma's physics does, and Arma's helicopter classes pull the nose to the velocity vector.
    useCoreRigidBody = 1;

    //How many engines, when no hitpoint declares them. This airframe's hitpoints do, so the
    //count comes from there and this is the fallback.
    numEngines = 2;

    #include "bmkhs_config\helisim_airfoils.hpp"
    #include "bmkhs_config\helisim_components.hpp"
    #include "bmkhs_config\helisim_controls.hpp"
    #include "bmkhs_config\helisim_damageParts.hpp"
    #include "bmkhs_config\helisim_engine.hpp"
    #include "bmkhs_config\helisim_flightControls.hpp"
    #include "bmkhs_config\helisim_fuel.hpp"
    #include "bmkhs_config\helisim_fuselage.hpp"
    #include "bmkhs_config\helisim_mass.hpp"
    #include "bmkhs_config\helisim_misc.hpp"
    #include "bmkhs_config\helisim_rotor.hpp"
    #include "bmkhs_config\helisim_simpleRotor.hpp"
    #include "bmkhs_config\helisim_wheels.hpp"
    #include "bmkhs_config\helisim_wings.hpp"
};
