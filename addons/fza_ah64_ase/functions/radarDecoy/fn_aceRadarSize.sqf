/* ----------------------------------------------------------------------------
Function: fza_ase_fnc_aceRadarSize

Description:
    How large a target looks to radar next to the one the Doppler seeker's chances are tuned
    for: its radarTargetSize over ASE_RADAR_SIZE_REF, kept between ASE_RADAR_SIZE_MIN and
    ASE_RADAR_SIZE_MAX. A class without a radarTargetSize counts as 1. Cached per class.

Parameters:
    _target - Target

Returns:
    Size against the reference <NUMBER>

Examples:
    _target call fza_ase_fnc_aceRadarSize

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_ase\headers\radarDecoy.h"
params ["_target"];

if (isNil "fza_ase_radarSizes") then {fza_ase_radarSizes = createHashMap;};
fza_ase_radarSizes getOrDefaultCall [typeOf _target, {
    private _size = getNumber (configOf _target >> "radarTargetSize");
    if (_size <= 0) then {_size = 1;};
    ((_size / ASE_RADAR_SIZE_REF) max ASE_RADAR_SIZE_MIN) min ASE_RADAR_SIZE_MAX
}, true]
