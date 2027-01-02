/* ----------------------------------------------------------------------------
Function: fza_light_fnc_lamps

Description:
    Shows the helicopter's position lights and strobes on this machine while its
    collision light is on (fza_light_fnc_controller), as the pilot's NAV and
    ANTI COL levers are set.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_light_fnc_lamps
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_light\headers\lightConstants.h"
params ["_heli"];

if (!hasInterface) exitWith {};

[{
    params ["_args", "_handle"];
    _args params ["_heli", "_shown", "_lamps"];

    if (!alive _heli) exitWith {
        {deleteVehicle _x} forEach _lamps;
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    private _state = [];
    if (isCollisionLightOn _heli && {_heli distance (positionCameraToWorld [0, 0, 0]) < LIGHT_LAMP_RANGE}) then {
        // Lever positions, 1 is OFF
        private _nav    = round (2 * (_heli animationPhase "plt_extlt_nav"));
        private _strobe = round (2 * (_heli animationPhase "plt_anticollision"));
        // An AI crew switches the lights without the levers
        if (_nav == 1 && _strobe == 1 && {crew _heli findIf {isPlayer _x} < 0}) then {
            _nav    = 0;
            _strobe = 0;
        };
        _state = [_nav, _strobe, _heli animationSourcePhase "light_fin" > 0.5];
    };
    if (_state isEqualTo _shown) exitWith {};

    {deleteVehicle _x} forEach _lamps;
    _lamps = [];
    _args set [1, _state];
    _args set [2, _lamps];
    if (_state isEqualTo []) exitWith {};
    _state params ["_nav", "_strobe", "_fin"];

    if (_nav != 1) then {
        private _level = ["dim", "brt"] select (_nav == 2);
        private _positions = ["nav_left", "nav_right"];
        if (_fin) then {_positions pushBack "nav_tail"};
        {
            private _lamp = (format ["fza_ah64_lamp_%1_%2", _x, _level]) createVehicleLocal [0, 0, 0];
            _lamp attachTo [_heli, _heli selectionPosition ["light_" + _x, "Memory"]];
            _lamps pushBack _lamp;
        } forEach _positions;
    };

    if (_strobe != 1) then {
        // Each colour has a bulb of its own in the housings
        ([["red", LIGHT_STROBE_RED], ["white", LIGHT_STROBE_WHITE]] select (_strobe == 2)) params ["_name", "_colour"];
        // The glow blinks by its config, and the beam by the same times counted from when both were made
        private _flash = {
            params ["_heli", "_lamps", "_name", "_colour", "_side", "_outboard"];
            private _at   = _heli selectionPosition [format ["light_strobe_%1_%2", _name, _side], "Memory"];
            private _lamp = ("fza_ah64_lamp_strobe_" + _name) createVehicleLocal [0, 0, 0];
            _lamp attachTo [_heli, _at];
            private _beam = "#lightreflector" createVehicleLocal [0, 0, 0];
            _beam setLightColor _colour;
            _beam setLightAmbient [0, 0, 0];
            _beam setLightIntensity 0;
            _beam setLightConePars LIGHT_STROBE_CONE;
            _beam setLightAttenuation LIGHT_STROBE_ATTENUATION;
            _beam setLightDayLight false;
            _beam setLightUseFlare false;
            _beam attachTo [_heli, _at];
            _beam setVectorDirAndUp [[_outboard, 0, 0], [0, 0, 1]];
            _lamps append [_lamp, _beam];
            [{
                params ["_args", "_handle"];
                _args params ["_beam", "_start", "_period", "_lit"];
                if (isNull _beam) exitWith {[_handle] call CBA_fnc_removePerFrameHandler};
                private _elapsed = time - _start;
                private _now     = floor (_elapsed / LIGHT_STROBE_PERIOD);
                // A frame of light in each period, however long the frames are
                private _on = _now != _period || {_elapsed % LIGHT_STROBE_PERIOD < LIGHT_STROBE_ON};
                _args set [2, _now];
                if (_on isEqualTo _lit) exitWith {};
                _args set [3, _on];
                _beam setLightIntensity ([0, LIGHT_STROBE_INTENSITY] select _on);
            }, 0, [_beam, time, -1, false]] call CBA_fnc_addPerFrameHandler;
        };
        [_heli, _lamps, _name, _colour, "left", -1] call _flash;
        [{
            params ["_flash", "_right"];
            if ((_right # 1) findIf {!isNull _x} >= 0) then {_right call _flash};
        }, [_flash, [_heli, _lamps, _name, _colour, "right", 1]], LIGHT_STROBE_PERIOD / 2] call CBA_fnc_waitAndExecute;
    };
}, 0.25, [_heli, [], []]] call CBA_fnc_addPerFrameHandler;
