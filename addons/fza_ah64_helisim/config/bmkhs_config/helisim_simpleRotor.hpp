/////////////////////////////////////////////////////////////////////////////////////////////
// Rotors - Simple //////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////
//A rotor is a hub at a position turning blades of a given size, so its geometry, its blade
//and what it does with the controls are defined together here. Core reads numSimpleRotors
//and loops; nothing downstream indexes by rotor NUMBER.
//
//The simple model works four fixed blade positions and scales by blade count, so the lift
//and drag tables carry what the rotor does rather than deriving it per blade element.
//
//  type         - "main" or "tail". What the rotor IS, so Core never assumes rotor 0 is
//                 the main one.
//  direction    - "ccw" or "cw", seen from above.
//  numBlades    - the four modelled positions are scaled to this.
//  pivot[]      - hub position, {lateral, longitudinal, vertical} in m,
//                 right-positive / nose-positive / up-positive
//  rotation[]   - disc orientation, {pitch, roll, yaw} in deg
//  mastLength   - m along the disc's own up axis, from pivot to hub
//  gearRatio    - rotor to engine shaft; shared with the transmission model
//  torqueTau    - s, torque filter time constant
//  damageRole   - the hitpoint role that destroys this rotor (helisim_hitpoints.hpp). A rotor
//                 that declares none cannot be destroyed.
//
//  BLADE
//  bladeRadius  - m
//  bladeChord   - m
//  bladeMass    - kg, one blade
//
//  DISC TILT - min / mid / max in deg, interpolated from the centred stick. A rotor whose
//  disc does not tilt declares zeroes.
//
//  coneAngle    - deg at full collective. Coning lifts the tips, so the thrust position
//                 moves inboard and the disc carries a vertical arm.
//  rollLiftCoef / pitchLiftCoef - the cyclic lift coefficient, independent of the
//                 collective's. This is what makes the fore/aft and left/right blades carry
//                 different lift, so the pitch and roll moments come out of real forces at
//                 real positions rather than being applied as a torque. Core scales both
//                 with collective: see cyclicFade below.
//  gndEffValue  - thrust multiplier on the deck, fading to 1.0 by one rotor diameter up.
//                 A rotor that does not sit in ground effect declares 1.0.
//  reacTqScalar - scales the tangential blade drag that produces the yaw reaction. The same
//                 drag drives the transmission, which this does not touch.
//  autoTorque   - autorotation driving torque per fpm of descent. Main rotor only.
//  sideForceCorrection[] - optional, {in-plane airspeed kt, fraction of thrust}: a side force to the
//                 retreating side (left for ccw), no torque - the side force four positions cannot make.
//
//  liftCoefTable / dragCoefTable - rows are the control axis that loads this rotor
//  (collective for a main, pedal for a tail), columns are the airspeeds in the header row,
//  kt. The drag table carries induced and profile together, and its airspeed columns carry
//  how they vary with speed - that is what the transmission feels.

    numSimpleRotors = 2;
    //Cyclic lift coefficients against collective - {scale at the floor, collective at or below
    //which the floor applies, collective at or above which they are full}. The floor is the
    //authority left in an autorotation. 0.20 is taxi power (30% torque), 0.30 is 48% torque.
    //Required with wheels.
    cyclicFade[] = {0.5, 0.20, 0.30};
    //Gross mass the main rotor tables were fitted at - 18,000 lb. Core adjusts lift for weight from it.
    fitGrossMass = 8165; //kg
    //Rotor limits, Nr - {normal low, normal high, high rotor, maximum}; below and above normal is transient.
    nrLimits[] = {0.95, 1.05, 1.06, 1.10};
    class SimpleRotors {
        class SimpleRotor01 {
            type             = "main";
            direction        = "ccw";
            damageRole       = "mainRotor";
            numBlades        = 4;
            pivot[]          = {0.00, 2.06, 0.000};
            rotation[]       = {0.00, 0.00, 0.000};
            mastLength       = 0.70;      //m
            gearRatio        = 72.291;
            torqueTau        = 0.10;      //s

            bladeRadius      = 7.315;     //m
            bladeChord       = 0.533;     //m
            bladeMass        = 72.108;    //kg

            pitchFlapMin     = -10.0;     //deg
            pitchFlapMid     =   0.0;
            pitchFlapMax     =  20.0;
            rollFlapMin      = -10.5;
            rollFlapMid      =   0.0;
            rollFlapMax      =   7.0;

            coneAngle        = 12.0;  //deg at full collective
            rollLiftCoef     = 0.137; //0.19 > 0.15 > 0.167
            pitchLiftCoef    = 0.136; //0.36 > 0.54 > 0.72 > 0.40
            gndEffValue      = 1.225;
            reacTqScalar     = 1.00;
            autoTorque       = 0.4064;    //per fpm of descent
            //Rig fit: hover 3 deg left side low; ball centered, sideslip 6 / 2 / 2.5 / 4 / 5 at 40 / 70 / 90 / 120 / 140 kt
            sideForceCorrection[] = {
                {  0,  0.0287},
                { 40,  0.0616},
                { 70,  0.0551},
                { 90,  0.0621},
                {120,  0.0852},
                {140,  0.1131}
            };

            //Fitted by rotortables.py (AIRCRAFT_GUIDE, "Fitting the main rotor tables") at the game's CoM
            //at 18,000 lb: sea level, 15 C, OGE - 18,000 lb 94% at 0.64, 19,200 lb 100%, 20,260 lb 112%,
            //21,000 lb 125% (the peak, 0.766); the AH-64D power curve at 18,000 lb, max range 120 kt,
            //extended past 140 kt along its slope. Trims 7.5 deg nose low at 130 kt, 5.1 at 90. Full-down
            //collective falls from the 18% idle torque to 0.5% by 60 kt, so power-on autos overrun the engines.
            //------------Coll----0-------10------20------30------40------50------60------70------80------90------100-----110-----120-----130-----140-----150-----160-----180 kt
            liftCoefTable[] = {
                        {"A/S",     0,     10,     20,     30,     40,     50,     60,     70,     80,     90,    100,    110,    120,    130,    140,    150,    160,    180}
                        ,{0.000, 0.0373, 0.0387, 0.0409, 0.0449, 0.0513, 0.0595, 0.0663, 0.0749, 0.0828, 0.0827, 0.0880, 0.0857, 0.0721, 0.0725, 0.0703, 0.0681, 0.0659, 0.0616}
                        ,{0.766, 0.3523, 0.3649, 0.3860, 0.4239, 0.4842, 0.5617, 0.6250, 0.7064, 0.7815, 0.7803, 0.8302, 0.8090, 0.6801, 0.6837, 0.6632, 0.6426, 0.6220, 0.5808}
                        ,{0.844, 0.3372, 0.3492, 0.3694, 0.4057, 0.4633, 0.5376, 0.5982, 0.6760, 0.7479, 0.7468, 0.7945, 0.7742, 0.6509, 0.6543, 0.6346, 0.6149, 0.5952, 0.5558}
                        ,{0.922, 0.3111, 0.3222, 0.3408, 0.3743, 0.4275, 0.4960, 0.5519, 0.6238, 0.6901, 0.6890, 0.7330, 0.7143, 0.6005, 0.6037, 0.5856, 0.5674, 0.5492, 0.5128}
                        ,{1.000, 0.2699, 0.2795, 0.2956, 0.3247, 0.3709, 0.4303, 0.4788, 0.5411, 0.5987, 0.5977, 0.6359, 0.6197, 0.5210, 0.5237, 0.5080, 0.4922, 0.4764, 0.4449}
                        };

            dragCoefTable[] = {
                        {"A/S",     0,     10,     20,     30,     40,     50,     60,     70,     80,     90,    100,    110,    120,    130,    140,    150,    160,    180}
                        ,{0.000, 0.0078, 0.0039, 0.0019, 0.0013, 0.0006, 0.0004, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002, 0.0002}
                        ,{0.640, 0.0432, 0.0428, 0.0422, 0.0414, 0.0410, 0.0410, 0.0410, 0.0410, 0.0410, 0.0410, 0.0410, 0.0410, 0.0410, 0.0421, 0.0432, 0.0432, 0.0432, 0.0432}
                        ,{0.690, 0.0460, 0.0456, 0.0450, 0.0441, 0.0437, 0.0437, 0.0437, 0.0437, 0.0437, 0.0437, 0.0437, 0.0437, 0.0437, 0.0449, 0.0460, 0.0460, 0.0460, 0.0460}
                        ,{0.734, 0.0517, 0.0512, 0.0505, 0.0495, 0.0491, 0.0491, 0.0491, 0.0491, 0.0491, 0.0491, 0.0491, 0.0491, 0.0491, 0.0504, 0.0517, 0.0517, 0.0517, 0.0517}
                        ,{0.766, 0.0580, 0.0575, 0.0567, 0.0556, 0.0551, 0.0551, 0.0551, 0.0551, 0.0551, 0.0551, 0.0551, 0.0551, 0.0551, 0.0566, 0.0580, 0.0580, 0.0580, 0.0580}
                        ,{0.844, 0.0754, 0.0748, 0.0737, 0.0723, 0.0717, 0.0717, 0.0717, 0.0717, 0.0717, 0.0717, 0.0717, 0.0717, 0.0717, 0.0735, 0.0754, 0.0754, 0.0754, 0.0754}
                        ,{0.922, 0.1044, 0.1035, 0.1021, 0.1001, 0.0992, 0.0992, 0.0992, 0.0992, 0.0992, 0.0992, 0.0992, 0.0992, 0.0992, 0.1018, 0.1044, 0.1044, 0.1044, 0.1044}
                        ,{1.000, 0.1509, 0.1495, 0.1474, 0.1445, 0.1433, 0.1433, 0.1433, 0.1433, 0.1433, 0.1433, 0.1433, 0.1433, 0.1433, 0.1471, 0.1509, 0.1509, 0.1509, 0.1509}
                        };
        };

        class SimpleRotor02 {
            type             = "tail";
            direction        = "ccw";
            damageRole       = "tailRotor";
            numBlades        = 4;
            pivot[]          = {0.00, -6.98, -0.075};
            rotation[]       = {0.00, 90.00,  0.000};
            mastLength       = -0.87;     //m
            gearRatio        = 14.90;
            torqueTau        = 0.10;      //s

            bladeRadius      = 1.402;     //m
            bladeChord       = 0.253;     //m
            bladeMass        = 5.131;     //kg

            //The tail disc does not tilt - pedal changes its pitch, not its plane.
            pitchFlapMin     = 0.0;
            pitchFlapMid     = 0.0;
            pitchFlapMax     = 0.0;
            rollFlapMin      = 0.0;
            rollFlapMid      = 0.0;
            rollFlapMax      = 0.0;

            coneAngle        = 0.0;
            rollLiftCoef     = 0.0;
            pitchLiftCoef    = 0.0;
            gndEffValue      = 1.0;
            reacTqScalar     = 1.00;
            autoTorque       = 0.0;

            //Pedal through controlMap is the table key: the map is the feel (the H-60's). Rig fit: the real pedal at
            //every speed (hover OGE -0.33, 20 kt -0.18, 40 kt +0.10, 90 kt +0.275), 25.6 kNm per in about it.
            controlMap[] = {
                {-1.00, -1.0000},
                {-0.75, -0.8875},
                {-0.50, -0.6250},
                {-0.25, -0.2700},
                { 0.00,  0.0000},
                { 0.25,  0.3900},
                { 0.50,  0.7000},
                { 0.75,  0.8900},
                { 1.00,  1.0000}
            };
            //-----------Pedal----0-------20------40------70------90------100-----120-----130-----140 kt
            liftCoefTable[] = {
                         {"A/S",    0,     20,     40,     70,     90,    100,    120,    130,    140}
                        ,{-1.00, 0.5149, 0.5911, 0.5653, 0.4902, 0.6189, 0.6082, 0.6017, 0.6256, 0.7446}
                        ,{ 0.00, 0.2251, 0.2100, 0.2757, 0.2121, 0.2568, 0.2462, 0.2812, 0.2967, 0.3893}
                        ,{ 1.00,-0.0464,-0.1469, 0.0044,-0.0484,-0.0824,-0.0929,-0.0190,-0.0114, 0.0566}
                        };
            //-----------Pedal----0-------20------40------70------90------100-----120-----130-----140 kt
            dragCoefTable[] = {
                         {"A/S",    0,     20,     40,     70,     90,    100,    120,    130,    140}
                        ,{-1.00, 0.0645, 0.0669, 0.0606, 0.0507, 0.0582, 0.0564, 0.0567, 0.0646, 0.0711}
                        ,{ 0.00, 0.0357, 0.0324, 0.0364, 0.0295, 0.0322, 0.0309, 0.0356, 0.0446, 0.0496}
                        ,{ 1.00, 0.0155, 0.0147, 0.0203, 0.0175, 0.0194, 0.0180, 0.0211, 0.0273, 0.0298}
                        };
        };
    };
