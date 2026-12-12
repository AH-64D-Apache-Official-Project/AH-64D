/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_carArmoured
Description: Whether a car keeps fragments out. Trucks do not, although they
    have as much armor in their config as armoured cars.
Parameters: _veh - the car
Returns: True if it does
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_veh"];

!(_veh isKindOf "Truck_F") && {getNumber (configOf _veh >> "armor") >= HYDRA_VEHICLE_ARMOURED}
