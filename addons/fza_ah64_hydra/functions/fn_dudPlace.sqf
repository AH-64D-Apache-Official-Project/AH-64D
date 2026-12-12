/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_dudPlace
Description: Server side. Leaves duds near where the others went off, once no
    more have for a few seconds, as those would set them off, for Zeus to edit.
Parameters: _emitters - bursts, see fza_hydra_fnc_fragField
            _count    - how many to leave, 0 to only make waiting ones wait longer
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_emitters", "_count"];

for "_i" from 1 to _count do {
    private _pos = ((selectRandom _emitters) # 0) getPos [random HYDRA_DUD_SCATTER, random 360];
    if (!surfaceIsWater _pos) then {fza_hydra_dudsWaiting pushBack _pos};
};
if (fza_hydra_dudsWaiting isEqualTo []) exitWith {};

private _waiting = fza_hydra_dudsReadyAt != -1;
fza_hydra_dudsReadyAt = CBA_missionTime + HYDRA_DUD_DELAY;
if _waiting exitWith {};

[{CBA_missionTime >= fza_hydra_dudsReadyAt}, {
    fza_hydra_dudsReadyAt = -1;
    private _duds = fza_hydra_dudsWaiting apply {
        private _dud = createMine [HYDRA_DUD_MINE, [_x # 0, _x # 1, 0], [], 0];
        _dud setDir random 360;
        _dud
    };
    fza_hydra_dudsWaiting = [];
    fza_hydra_duds = (fza_hydra_duds select {!isNull _x}) + _duds;
    [_duds, allCurators] call fza_hydra_fnc_dudsToZeus;
}] call CBA_fnc_waitUntilAndExecute;
