/* ----------------------------------------------------------------------------
Function: fza_light_fnc_flashlight

Description:
    Turns the player's flashlight on or off: a light beside the eye that shines
    where they look in the cockpit. Only they see it.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    [] call fza_light_fnc_flashlight
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
if (!isNil "fza_light_flashlight") exitWith {
    deleteVehicle fza_light_flashlight;
    fza_light_flashlight = nil;
    playSound "fza_ah64_switch_flip4";
};
if !(vehicle player isKindOf "fza_ah64base") exitWith {};
playSound "fza_ah64_switch_flip4";

fza_light_flashlight = "#lightreflector" createVehicleLocal [0, 0, 0];
fza_light_flashlight setLightColor [1, 0.92, 0.8];
fza_light_flashlight setLightAmbient [0, 0, 0];
fza_light_flashlight setLightConePars [35, 12, 2];
fza_light_flashlight setLightAttenuation [0, 0, 0, 4, 2, 4];
fza_light_flashlight setLightDayLight true;
fza_light_flashlight setLightUseFlare false;

[{
    params ["_args", "_handle"];
    _args params ["_heli", "_light"];
    if (isNull _light || {!alive player} || {vehicle player != _heli}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        if (!isNull _light) then {
            deleteVehicle _light;
            fza_light_flashlight = nil;
        };
    };
    _light setLightIntensity ([0, 60] select (cameraView == "INTERNAL"));
    private _eye = _heli worldToModelVisual (positionCameraToWorld [0.15, 0.05, 0]);
    private _dir = (_heli worldToModelVisual (positionCameraToWorld [0, 0, 1])) vectorDiff _eye;
    _light attachTo [_heli, _eye];
    _light setVectorDirAndUp [_dir, (_heli worldToModelVisual (positionCameraToWorld [0.15, 1.05, 0])) vectorDiff _eye];
}, 0, [vehicle player, fza_light_flashlight]] call CBA_fnc_addPerFrameHandler;
