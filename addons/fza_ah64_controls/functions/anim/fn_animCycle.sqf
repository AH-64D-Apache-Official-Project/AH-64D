/* ----------------------------------------------------------------------------
Function: fza_fnc_animCycle

Description:
    Moves a cockpit lever to its next position, the last back to the first.

Parameters:
    _heli - The helicopter
    _animation - The lever's animation
    _positions - How many positions it has, evenly spaced

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "plt_extlt_nav", 3] call fza_fnc_animCycle
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_animation", "_positions"];

private _last = _positions - 1;
private _next = (round ((_heli animationPhase _animation) * _last) + 1) % _positions;
_heli animateSource [_animation, _next / _last, 0.005];
