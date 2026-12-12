/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponAim

Description:
    Aims each weapon along the line of sight of the crew station driving it
    (fza_fnc_wasHolder): the gun's holder aims the gun, the rockets' driver the
    rocket pylons and steering cursor (the CPG in COOP), the missiles' holder
    the missile pylons. Each crew station can drive a different weapon at the
    same time. What no one drives the CPG, or without a player CPG the pilot,
    stows.

    Run on every crew station's machine. It animates the gun and pylons it
    drives or stows, and publishes for the other crew station, the fire
    executor (fza_fnc_weaponFireExecute) and the displays:
        fza_ah64_weaponInhibit_gun/_rkt/_msl - [inhibit, block, seat], from
            the weapon's driver; a block, or another seat's values, stops it
            firing
        fza_ah64_sightInhibit_plt/_cpg       - the crew station's own line of
            sight inhibit, from its own machine
        the rocket steering azimuth, pylon elevation, time of flight and the
        gun aim

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Author:
    Snow(Dryden), BradMick
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\bmkhs_helisim\functions\systems\systems.hpp"
#include "\bmkhs_helisim\functions\core\core.hpp"
params["_heli"];

#define WEP_TYPE(_mag) (if ((_mag) == "") then {""} else {getText (configFile >> "cfgMagazines" >> (_mag) >> "fza_pylonType")})
#define SCALE_METERS_FEET 3.28084
#define GUN_FIXED_EL 6
// Hellfire rate limit deg/s; the ballistic limits m
#define MSL_RATE_LIMIT 30
#define MSL_BAL_LIMIT 8000
#define RKT_BAL_LIMIT 7500

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};

private _sight   = [_heli, "fza_ah64_sight"] call fza_fnc_getSeatVariable;
private _acBusOn = _heli getVariable "bmkhs_acBusOn";
private _nts     = (_heli getVariable "fza_ah64_fcrNts") # 0;
private _ntspos  = (_heli getVariable "fza_ah64_fcrNts") # 1;

// This crew station's own line of sight inhibit: the FCR as sight with no target
private _losInhibit = ["", "TARGET DATA?"] select (_acBusOn && {_sight == SIGHT_FCR} && {isNull _nts});
[_heli, "fza_ah64_sightInhibit_" + _seat, _losInhibit] call fza_fnc_updateNetworkGlobal;

([_heli] call fza_fnc_wasState) params ["", "", "", "_rktDriver", "_gunHolder", "_mslHolder"];
private _stower   = ["plt", "cpg"] select (isPlayer gunner _heli);
private _driveGun = _gunHolder == _seat;
private _driveRkt = _rktDriver == _seat;
private _driveMsl = _mslHolder == _seat;
private _stowGun  = _gunHolder == "" && {_seat == _stower};
private _stowRkt  = _rktDriver == "" && {_seat == _stower};
private _stowMsl  = _mslHolder == "" && {_seat == _stower};
if !(_driveGun || _driveRkt || _driveMsl || {_seat == _stower}) exitWith {};

private _armed           = _heli getVariable ["fza_ah64_armSafeArmed", false];
// The HMD sight's LOS is the head's, tracked by the IHADSS helmet; without it, the aircraft's nose
private _hasHelmet       = [player] call fza_ihadss_fnc_hasHelmet;
private _hmdOrigin       = [getPosASLVisual _heli, AGLToASL positionCameraToWorld [0, 0, 0]] select _hasHelmet;
private _onGnd           = [_heli] call bmkhs_fnc_stateOnGround;
private _pylonMagazines  = getPylonMagazines _heli;
private _firstPylonMags  = [_pylonMagazines#0,_pylonMagazines#4,_pylonMagazines#8,_pylonMagazines#12];
private _rktAdjustment   = 0;
private _mslAdjustment   = 0;
private _targVel         = [0, 0, 0];
private _targPos         = [0, 0, 0];
private _worldTargetpos  = [0, 0, 0];

private _gunDamage     = (_heli getHitPointDamage "hit_msnEquip_gun_turret" > SYS_WPN_DMG_THRESH);
private _magDamage     = (_heli getHitPointDamage "hit_msnEquip_magAndRobbie" > SYS_WPN_DMG_THRESH && _heli animationPhase "magazine_set_1200" == 1);
private _utilLevelMin  = (_heli getVariable "bmkhs_utilLevel_pct" < SYS_HYD_MIN_LVL);
private _utilHydFailed = (_heli getVariable "bmkhs_utilHydPsi" < SYS_MIN_HYD_PSI);
private _dcBusOn       = _heli getVariable "bmkhs_dcBusOn";
private _gunFailed = (_utilHydFailed || _utilLevelMin || _gunDamage || !_acBusOn || !_dcBusOn || _magDamage);
private _mainturret = 0;
private _maingun = 0.298;

// Without AC power the sights and the gun are fixed forward
private _sightFixed = !_acBusOn;
if _sightFixed then {_sight = -1};

// Rocket pylon travel, less on the ground
private _pylonMin = [HYDRA_PYLON_MIN_AIR, HYDRA_PYLON_MIN_GROUND] select _onGnd;
private _origin   = getPosASLVisual _heli;
private _losDir   = _heli vectorModelToWorldVisual [0, 1, 0];
private _range    = 0;

// This crew station's line of sight, only when it drives a weapon
if (_driveGun || _driveRkt || _driveMsl) then {
    switch (_sight) do {
        case SIGHT_FCR:{
            _targpos = _heli modelToWorldVisual [0,1000,0];
            if (!isNull _nts) then {
                _targPos = _ntspos;
                if (isVehicleRadarOn _heli) then {
                    _targPos = aimPos _nts;
                    _targVel = velocity _nts;
                };
            };
        };
        case SIGHT_HMD:{
            _targPos = if (_hasHelmet) then {AGLToASL (positionCameraToWorld [0, 0, 1000])} else {_heli modelToWorldVisualWorld [0, 1000, 0]};
        };
        case SIGHT_TADS:{
            private _camPosASL = _heli modelToWorldVisualWorld (_heli selectionPosition "laserEnd");
            _worldTargetpos = _camPosASL vectorAdd (([_heli, "TADS"] call fza_fnc_targetingAcqVec) vectorMultiply 50000);
            _targPos = terrainIntersectAtASL [_camPosASL, _worldTargetpos];
        };
    };
    if (_targPos isEqualTo [0,0,0] && _sight == SIGHT_TADS) then {
        _targPos = _worldTargetpos;
    };
    _origin = switch (_sight) do {
        case SIGHT_TADS: {_heli modelToWorldVisualWorld (_heli selectionPosition "laserEnd")};
        case SIGHT_HMD:  {_hmdOrigin};
        default          {getPosASLVisual _heli};
    };
    private _dir = _origin vectorFromTo _targPos;
    if (_dir isNotEqualTo [0, 0, 0]) then {_losDir = _dir};
    _range = ([_heli, player] call fza_fnc_targetingRange) # 0;
};

private _rktFuze = ["", 0, 0];
if (_driveRkt) then {
    private _inhibit = _losInhibit;
    private _block   = 0;
    // Aimed along the sight line at the crew station's range source range, not the true range to what it looks at. The
    // payload fuzes are set from the same range, with the sights fixed forward too.
    private _rktDir    = [_losDir, _heli vectorModelToWorldVisual [0, 1, 0]] select _sightFixed;
    private _rktTarget = _origin vectorAdd (_rktDir vectorMultiply _range);

    // A payload that falls onto the target is aimed at its burst, above and short of it
    private _launchPos = _heli modelToWorldVisualWorld HYDRA_LAUNCH_POS(_heli);
    private _rktAmmo   = getText (configFile >> "CfgWeapons" >> (_heli getVariable ["fza_ah64_selectedRocket", ""]) >> "fza_ammoType");
    (([_rktAmmo] call fza_hydra_fnc_payloadConfig) # 0) params ["_fuzeShort", "_fuzeHeight", "_fuzeFall", "_fuzeMin", "_fuzeMax"];
    private _airburst = !_sightFixed && {_fuzeHeight > 0} && {_range >= _fuzeMin} && {_range <= _fuzeMax};
    private _burstAt  = [-1, ((_range max _fuzeMin) min _fuzeMax) - _fuzeShort] select (_fuzeShort > 0);
    private _aimPos   = _rktTarget;
    if _airburst then {
        private _back = _launchPos vectorDiff _rktTarget;
        _back set [2, 0];
        _aimPos = (_rktTarget vectorAdd (_targVel vectorMultiply _fuzeFall)) vectorAdd ((vectorNormalized _back) vectorMultiply _fuzeShort);
        _aimPos = _aimPos vectorAdd [0, 0, _fuzeHeight];
    };

    // The rocket's own solution through its flight, leading a moving radar target (fza_hydra_fnc_aimSolve). Solved 20 times
    // a second for its correction, which is applied to the aim point every frame. The pylons are commanded to its
    // elevation and the steering cursor to its azimuth from the nose; the pylons still take their time to get there.
    private _rktIndex = _firstPylonMags findIf {WEP_TYPE(_x) == "rocket"};
    private _rktMag   = "";
    if (_rktIndex != -1) then {_rktMag = _firstPylonMags # _rktIndex};
    private _solution = _heli getVariable ["fza_hydra_solution", [-1, [0, 0, 0], 0, "", 0]];
    if (time - (_solution # 0) > 0.05) then {
        ([_heli, _aimPos, _targVel, _solution # 1, _rktMag, _burstAt] call fza_hydra_fnc_aimSolve) params ["", "_rktTof", "_correction", "_burst"];
        private _fuze = 0;
        if (_fuzeShort > 0) then {_fuze = [_burst, _rktTof] select _airburst};
        if _airburst then {_burstAt = _launchPos vectorDistance (_aimPos vectorAdd (_targVel vectorMultiply _rktTof))};
        _solution = [time, _correction, _fuze, _rktAmmo, _burstAt];
        _heli setVariable ["fza_hydra_solution", _solution];
        // The time of flight a volley is launched with (RKT TOF, fza_hydra_fnc_fired), to the tenth of a second
        if (!_sightFixed) then {
            [_heli, "fza_ah64_rocketSolutionTof", (round (_rktTof * 10)) / 10] call fza_fnc_updateNetworkGlobal;
        };
    };
    // To the tenth of a second and 10 m, so a moving aircraft does not send them every time
    if ((_solution # 2) > 0) then {
        _rktFuze = [_solution # 3, (round ((_solution # 2) * 10)) / 10, 10 * round ((_solution # 4) / 10), player];
    };
    if (!_sightFixed) then {
        (_heli vectorWorldToModelVisual (_launchPos vectorFromTo (_aimPos vectorAdd (_solution # 1)))) params ["_solX", "_solY", "_solZ"];
        _rktAdjustment = _solZ atan2 (sqrt (_solX * _solX + _solY * _solY));
        [_heli, "fza_ah64_rocketSteerAz", round ((_solX atan2 _solY) * 10) / 10] call fza_fnc_updateNetworkGlobal;

        // Inhibits, the most serious shown: the pylons failed with the utility hydraulics as on the WPN page,
        // too little G for the rotor to stay clear, the solution beyond the pylons' travel. Beyond it is only a warning in
        // the air; on the ground the rockets could strike it.
        private _rktInhibit = "";
        if !(_pylonMin < _rktAdjustment && _rktAdjustment < HYDRA_PYLON_MAX) then {_rktInhibit = "PYLON LIMIT"};
        if (([_heli] call fza_fnc_avionicsLoadFactor) < HYDRA_ACCEL_LIMIT_G) then {_rktInhibit = "ACCEL LIMIT"};
        if (_utilHydFailed || _utilLevelMin) then {_rktInhibit = "PYLON ERROR"};
        if (_rktInhibit == "" && {_range > RKT_BAL_LIMIT}) then {_rktInhibit = "BAL LIMIT"};
        if (_rktInhibit != "") then {
            _inhibit = _rktInhibit;
            if !(_rktInhibit == "PYLON LIMIT" && !_onGnd) then {_block = 1};
        };
    };
    if (!_armed) then {_inhibit = "SAFE"};
    [_heli, "fza_ah64_weaponInhibit_rkt", [_inhibit, _block, _seat]] call fza_fnc_updateNetworkGlobal;
};

// For rockets launched by another machine, with who aimed it (fza_hydra_fnc_payloadFired): from the rockets' driver,
// cleared by the crew station stowing them
if (_driveRkt || _stowRkt) then {
    [_heli, "fza_ah64_rocketFuze", _rktFuze] call fza_fnc_updateNetworkGlobal;
};

if (_driveMsl) then {
    private _inhibit = _losInhibit;
    private _block   = 0;
    if (!_sightFixed) then {
        private _velYZ = vectorMagnitude [velocityModelSpace _heli # 1, velocityModelSpace _heli # 2];
        private _hellfiretable = [[33, 4],[1000, -15]];
        private _hellfireZero = ([_hellfiretable, ((getPos _heli)#2*SCALE_METERS_FEET)] call fza_fnc_linearInterp) # 1;
        private _velocityComp  = [[0, _hellfireZero], [VEL_ETL, 0]];
        _mslAdjustment = ([_velocityComp, _velYZ] call fza_fnc_linearInterp) # 1;

        // Safety inhibits stop the launch; performance inhibits only warn the missile may not hit. The first safety
        // inhibit is shown, else the first performance one.
        private _safety      = [];
        private _performance = [];
        private _selectedMissile = _heli getVariable ["fza_ah64_selectedMissile", ""];
        // An RF missile cannot be fired until it is powered and aligned (fza_hellfire_fnc_rfPowerUpdate)
        if (_selectedMissile == "fza_agm114l_wep" && {([_heli] call fza_hellfire_fnc_rfState) != RF_STATE_READY}) then {
            _safety pushBack "MSL NOT RDY";
        };
        private _handoffData = _heli getVariable ["fza_ah64_tadsRfHandoffData", []];
        if (_selectedMissile == "fza_agm114l_wep" && _sight == SIGHT_TADS && _handoffData isEqualTo []) then {
            _safety pushBack "TARGET DATA?";
        };
        // A SAL seeker not tracking the TADS designation (fza_hellfire_fnc_backscatter)
        if (_selectedMissile != "fza_agm114l_wep" && {[_heli] call fza_hellfire_fnc_backscatter}) then {_safety pushBack "BACKSCATTER"};
        // At the range source's range, as the rockets and gun: the sight's line to the terrain passes through buildings
        if (_range > MSL_BAL_LIMIT) then {_safety pushBack "BAL LIMIT"};
        // Too little G for the rotor to stay clear of the missile
        if (([_heli] call fza_fnc_avionicsLoadFactor) < HYDRA_ACCEL_LIMIT_G) then {_safety pushBack "ACCEL LIMIT"};
        // Beyond the articulation limits: on the ground the missile could strike it
        if !(_pylonMin <= _mslAdjustment && _mslAdjustment <= HYDRA_PYLON_MAX) then {
            ([_performance, _safety] select _onGnd) pushBack "PYLON LIMIT";
        };
        // The launchers over 10 deg off the launch angle, or unknown with the pylons failed
        private _mslPylon = _firstPylonMags findIf {WEP_TYPE(_x) == "hellfire"};
        if (_utilHydFailed || _utilLevelMin
            || {_mslPylon != -1 && {abs ((_heli animationPhase ("pylon" + str (_mslPylon + 1))) - _mslAdjustment) > 10}}) then {
            _performance pushBack "PYLON ANGLE";
        };
        // The aircraft turning or rolling too hard for the missile to be launched accurately
        (angularVelocityModelSpace _heli) params ["_pitchRate", "_rollRate", "_yawRate"];
        if ((deg abs _pitchRate) max (deg abs _rollRate) max (deg abs _yawRate) > MSL_RATE_LIMIT) then {_performance pushBack "RATE LIMIT"};
        // Roll and yaw: an RF missile 20 deg each, the yaw to the target to be handed over. A SAL missile locked on before
        // launch 20 deg of roll; locked on after, 10 deg of roll and the target (no target at all too) 7.5 deg off the nose.
        private _isRf    = _selectedMissile == "fza_agm114l_wep";
        private _salLobl = !_isRf && {!isNil {[_heli] call fza_hellfire_fnc_salFindLaserDesignation}};
        if (abs ((_heli call fza_fnc_getPitchBank) # 1) > ([[10, 20] select _salLobl, 20] select _isRf)) then {_performance pushBack "ROLL LIMIT"};
        private _offNose = {
            (_heli worldToModelVisual (ASLToAGL _this)) params ["_tx", "_ty"];
            abs (_tx atan2 _ty)
        };
        if (_isRf) then {
            private _handoffPos = (_heli getVariable ["fza_ah64_fcrNts", [objNull, [0, 0, 0]]]) param [1, [0, 0, 0]];
            if (_sight == SIGHT_TADS) then {
                private _loblTarget = _heli getVariable ["fza_ah64_tadsRfHandoffLoblTarget", objNull];
                _handoffPos = [_handoffData param [0, [0, 0, 0]], getPosASL _loblTarget] select !isNull _loblTarget;
            };
            if (_handoffPos isNotEqualTo [0, 0, 0] && {(_handoffPos call _offNose) > 20}) then {_performance pushBack "YAW LIMIT"};
        } else {
            if (!_salLobl && {_targPos isEqualTo [0, 0, 0] || {(_targPos call _offNose) > 7.5}}) then {_performance pushBack "YAW LIMIT"};
        };

        if (_safety isNotEqualTo []) then {
            _inhibit = _safety # 0;
            _block   = 1;
        } else {
            if (_performance isNotEqualTo []) then {_inhibit = _performance # 0};
        };
    };
    if (!_armed) then {_inhibit = "SAFE"};
    [_heli, "fza_ah64_weaponInhibit_msl", [_inhibit, _block, _seat]] call fza_fnc_updateNetworkGlobal;
};

for "_i" from 0 to 3 do {
    if ((_utilHydFailed || _utilLevelMin)) exitWith {};
    private _pylon = "pylon" + str(_i + 1);
    private _pylonD = [4, 0] select _onGnd;
    private _type = WEP_TYPE(_firstPylonMags#_i);
    if (_type == "rocket") then {
        if (_driveRkt) exitWith {
            [_heli, _pylon, (_rktAdjustment max _pylonMin) min HYDRA_PYLON_MAX] call fza_anim_fnc_updateAnimations;
            [_heli, "fza_ah64_rocketPylonElev", _rktAdjustment] call fza_fnc_updateNetworkGlobal;
        };
        if (_stowRkt) then {[_heli, _pylon, _pylonD] call fza_anim_fnc_updateAnimations};
    };
    if (_type == "hellfire") then {
        if (_driveMsl) exitWith {
            [_heli, _pylon, _mslAdjustment] call fza_anim_fnc_updateAnimations;
        };
        if (_stowMsl) then {[_heli, _pylon, _pylonD] call fza_anim_fnc_updateAnimations};
    };
    if (_type == "auxTank" && {_seat == _stower}) then {
        [_heli, _pylon, +4] call fza_anim_fnc_updateAnimations;
    };
};

if !(_driveGun || _stowGun) exitWith {};

private _inhibit = _losInhibit;
private _block   = 0;
if (_driveGun) then {
    if (_gunFailed) exitWith {
        _block = 2;
    };
    // The gun's own solution: the sight LOS at the range source range, through the round's flight, leading a moving radar
    // target (fza_cannon_fnc_aimSolve)
    private _aimPoint = _origin vectorAdd (_losDir vectorMultiply _range);
    // Beyond the ballistic range of the round; not solved there, the gun holds its last solution
    private _outOfRange = _range > 4200;
    if (_outOfRange) then {_inhibit = "BAL LIMIT"};
    // Solved 20 times a second for its correction (superelevation and lead), which is applied to the aim point every
    // frame, so the gun follows the sight smoothly between solutions
    private _solution = _heli getVariable ["fza_cannon_solution", [-1, [0, 0, 0]]];
    if (!_outOfRange && {time - (_solution # 0) > 0.05}) then {
        _solution = [time, ([_heli, _aimPoint, _targVel, _solution # 1] call fza_cannon_fnc_aimSolve) # 2];
        _heli setVariable ["fza_cannon_solution", _solution];
    };
    private _muzzle = _heli modelToWorldVisualWorld (_heli selectionPosition ["usti hlavne", "Memory"]);
    (_heli vectorWorldToModelVisual (_muzzle vectorFromTo (_aimPoint vectorAdd (_solution # 1)))) params ["_solX", "_solY", "_solZ"];
    private _gunAzimuth   = _solX atan2 _solY;
    private _gunElevation = _solZ atan2 (sqrt (_solX * _solX + _solY * _solY));
    if !(-86 < _gunAzimuth && _gunAzimuth < 86) then {
        _inhibit = "AZ LIMIT";
    };
    if !(-60 < _gunElevation && _gunElevation < 11) then {
        _inhibit = "EL LIMIT";
    };
    // Out of coincidence while the gun is still slewing onto its commanded position, more than 1 deg off in either axis
    private _gunMode  = [_heli, "fza_ah64_gunMode"] call fza_fnc_getSeatVariable;
    private _gunFixed = _sightFixed || {!isNil "_gunMode" && {_gunMode == "FXD"}};
    (_heli getVariable ["fza_cannon_gunAim", [0, deg 0.298]]) params ["_gunAimAz", "_gunAimEl"];
    private _wantAz = [([_gunAzimuth, -86, 86] call BIS_fnc_clamp), 0] select _gunFixed;
    private _wantEl = [([_gunElevation, -60, 11] call BIS_fnc_clamp), GUN_FIXED_EL] select _gunFixed;
    if (_inhibit == "" && {abs (_wantAz - _gunAimAz) > 1 || {abs (_wantEl - _gunAimEl) > 1}}) then {
        _inhibit = "COINCIDENCE";
    };
    if (_inhibit != "") then {_block = 2};
    // Gun MODE FXD (WPN page) fixes the gun to the aircraft centerline, 6 deg up
    if (_gunFixed) exitWith {
        _mainturret = 0;
        _maingun = rad GUN_FIXED_EL;
    };
    _mainturret = -rad ([_gunAzimuth, -86, 86] call BIS_fnc_clamp);
    _maingun = rad ([_gunElevation, -60, 11] call BIS_fnc_clamp);
};
if (_gunFailed) then {
    _mainturret = _heli animationPhase "mainTurret";
    _maingun = 0.298;
};

// The gun turns to its commanded position at its own slew rate. Fired rounds leave along this exact direction
// (fza_cannon_fnc_fired); the animation is rounded and lags, so it only shows the barrel.
private _slewDt = ["fza_cannon_gunSlew"] call BIS_fnc_deltaTime;
(_heli getVariable ["fza_cannon_gunAim", [0, deg 0.298]]) params ["_gunAz", "_gunEl"];
private _slewStep = 120 * (_slewDt min 0.1);
_gunAz = _gunAz + ((((-deg _mainturret) - _gunAz) max -_slewStep) min _slewStep);
_gunEl = _gunEl + ((((deg _maingun) - _gunEl) max -_slewStep) min _slewStep);
_heli setVariable ["fza_cannon_gunAim", [_gunAz, _gunEl]];
_mainturret = -rad _gunAz;
_maingun    = rad _gunEl;

[_heli, "mainTurret", _mainturret] call fza_anim_fnc_updateAnimations;
[_heli, "mainGun", _maingun] call fza_anim_fnc_updateAnimations;

// The gun's aim for the machine that fires it, whose rounds leave along it (fza_cannon_fnc_fired), 10 times a second
if (isMultiplayer && {time - (_heli getVariable ["fza_ah64_gunAimPropagated", -1]) > 0.1}) then {
    _heli setVariable ["fza_ah64_gunAimPropagated", time];
    _heli setVariable ["fza_cannon_gunAim", _heli getVariable "fza_cannon_gunAim", true];
};

if (!_driveGun) exitWith {};
// The gun's trigger pressed straight after a rocket or missile launch
if ([_heli] call fza_fnc_weaponAltLaunch) then {
    _inhibit = "ALT LAUNCH";
    _block   = 2;
};
if (!_armed) then {_inhibit = "SAFE"};
[_heli, "fza_ah64_weaponInhibit_gun", [_inhibit, _block, _seat]] call fza_fnc_updateNetworkGlobal;
