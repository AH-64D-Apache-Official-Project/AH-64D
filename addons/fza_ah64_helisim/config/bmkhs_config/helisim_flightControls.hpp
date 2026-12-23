/////////////////////////////////////////////////////////////////////////////////////////////
// Flight Controls //////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////
    inputLagValue     = 0.95;
    //Auto taxi pitch floor
    autoTaxiPitchFloor = -5.0;    //deg

/////////////////////////////////////////////////////////////////////////////////////////////
// FMC              /////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////
//Field reference: \bmkhs_helisim\fmc.hpp. PID gains {kp, ki, kd, limit}. These are the
//tuning that defines how the aircraft handles - one set does not carry across airframes.
//Every feature works while the flight controls have pressure - primary, or utility down to
//the accumulator - and the computer has DC.
    class FMC {
        class Sas {
            gate[]      = {"bmkhs_fltCtrlsSupplied", "bmkhs_dcBusOn"};
            pitch[]     = {0.010, 0.0000, 0.000035, 0.00};
            roll[]      = {0.010, 0.0000, 0.000035, 0.00};
            yaw[]       = {0.0208, 0.00348, 0.00176, 0.002523};
        };
        class AttitudeHold {
            gate[]      = {"bmkhs_fltCtrlsSupplied", "bmkhs_dcBusOn"};
            subModes[]  = {"pos", "vel", "att"};
            posPitch[]  = {0.077, 0.0036, 0.062, 0.1};     //position / velocity hold
            posRoll[]   = {0.028, 0.0036, 0.046, 0.1};
            attPitch[]  = {0.0925, 0.0025, 0.0450, 0.1};
            attRoll[]   = {0.0400, 0.0015, 0.0180, 0.1};
        };
        class AltitudeHold {
            gate[]      = {"bmkhs_fltCtrlsSupplied", "bmkhs_dcBusOn"};
            rad[]       = {0.015, 0.00003, 0.0015, 0.05};
            //Vertical speed damped and an integral that works: holds through a turn, where the attitude hold
            //sits at its authority and the collective is free to pitch the nose
            bar[]       = {0.015, 0.006, 0.015, 0.15};
        };
        class HeadingHold {
            gate[]      = {"bmkhs_fltCtrlsSupplied", "bmkhs_dcBusOn"};
            subModes[]  = {"hdg", "yaw", "trn"};
            hdg[]       = {0.3000, 0.0800, 0.0200, 0.1};
            //Turn coordination. Error is lateral g and the output is clamped to the hold's
            //authority (0.1), so size these against that rather than the +-1 gauge.
            trn[]       = {1.0000, 0.2400, 1.2000, 0.1};
        };
    };

    //Keyboard rate command, sized to this aircraft's control authority: control per deg/s of rate error
    pidRateCommandPitch[] = {0.0300, 0.1500, 0.00030, 1.0};
    pidRateCommandRoll[]  = {0.0150, 0.0750, 0.00015, 1.0};
    //Yaw: right pedal has the more travel from the hover's 0.60 left, so the row asks no more of it than left can give.
    //No ki: it only builds on the right, left is on its stop. Flown 2026-12-23.
    pidRateCommandYaw[]   = {0.0300, 0.0000, 0.03500, 1.0};
    //Auto-pedal - the pilot's feet: the limit is the whole pedal (the hover alone takes 0.60 left). Ntt: low enough that
    //the foot keeps up slowing through 40 kt. Aero: the pilot's own pace, the limit over the 0.70 left 140 kt takes.
    //Flown 2026-12-23.
    pidAutoPedalHdg[]   = {0.0400, 0.0080, 0.0400, 1.00};
    pidAutoPedalNtt[]   = {0.0300, 0.0080, 0.0600, 1.00};
    pidAutoPedalAero[]  = {2.4000, 8.0000, 0.0300, 0.75};
    //Keyboard auto taxi: cyclic per kt of taxi speed error
    pidAutoTaxi[]       = {0.05144, 0.01029, 0.0000, 0.15};
    //Its roll, rolling on the wheels: cyclic per deg/s of roll rate, the limit the most cyclic
    pidAutoTaxiRoll[]   = {0.0000, 0.1000, 0.0000, 0.30};
