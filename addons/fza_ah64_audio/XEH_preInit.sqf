//Sound controllers are local to each machine, so every client drives its own
if (!hasInterface) exitWith {};

fza_audio_soundHelis = [];

private _engineCfg = configFile >> "CfgVehicles" >> "fza_ah64base" >> "BMKHS_HeliSim" >> "Engines" >> "Engine01";
fza_audio_ngRef = getNumber (_engineCfg >> "Compressor" >> "ngLimitMax");
if (fza_audio_ngRef <= 0) then {fza_audio_ngRef = 1};
//Light-off (fuel introduced) and engine out, as fractions of Ng
fza_audio_lightOffNg = getNumber (_engineCfg >> "Compressor" >> "lightOffNg");
fza_audio_ngMin      = getNumber (_engineCfg >> "ngMin");

fza_audio_soundFrameHandler = addMissionEventHandler ["EachFrame", {
    if (isGamePaused) exitWith {};

    private _lost = false;
    {
        if (alive _x) then {
            [_x, diag_deltaTime] call fza_audio_fnc_soundControllerUpdate;
        } else {
            _lost = true;
            if (!isNull _x) then {
                setCustomSoundController [_x, "CustomSoundController1", 0];
                setCustomSoundController [_x, "CustomSoundController2", 0];
                setCustomSoundController [_x, "CustomSoundController4", 0];
            };
        };
    } forEach fza_audio_soundHelis;

    if (_lost) then {
        fza_audio_soundHelis = fza_audio_soundHelis select {alive _x};
    };
}];
