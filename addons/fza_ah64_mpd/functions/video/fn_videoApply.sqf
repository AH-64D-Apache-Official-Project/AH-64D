/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_videoApply

Description:
    Shows an MPD's video underlay in a display's video group (FZA_MPD_VIDEO_GROUP),
    as its VIDEO page settings have it. The sensor's middle 4:3 is its image:
    NORM presents the centre 75% of it, WIDE 95% with black bars above and
    below, ZOOM 2:1 of WIDE; G/S presents WIDE. COLOR or MONO tints it
    green, SYMB BOOST darkens it, and the VID knob darkens it below its centre
    detent or lifts its dark areas above. BRT and DAY/NIGHT/MONO scale it
    (fza_mpd_looks, set each frame by fza_mpd_fnc_update). The FCR imagery is
    drawn by the display's page instead (fza_mpd_fnc_videoFcr).

Parameters:
    _heli    - The helicopter
    _side    - The MPD, 0 left or 1 right
    _display - The display holding the video group
    _show    - False hides it

Returns:
    True when video or the FCR imagery is shown

Examples:
    --- Code
    [_heli, 0, _display, true] call fza_mpd_fnc_videoApply
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_side", "_display", ["_show", true]];

private _group = _display displayCtrl 380;
if (isNull _group) exitWith {false};

// Whether there is an underlay, and when there last was, for fza_mpd_fnc_update
private _result = {
    _display setVariable ["fza_mpd_underlayShown", _this];
    if (_this) then {_display setVariable ["fza_mpd_underlayTime", diag_tickTime]};
    _this
};

private _video = [_heli, _side] call fza_mpd_fnc_videoState;
_video params ["_underlay", "_view", "", "_color", "_symb", "_gs", "_knob"];
if (_gs) then {_view = MPD_VIDEO_VIEW_WIDE};
private _target  = "";
private _imagery = "";
if (_show && {_heli getVariable ["bmkhs_acBusOn", false]}) then {
    ([_heli, _underlay] call fza_mpd_fnc_videoSource) params ["_source", "", "_fcr"];
    _target  = _source;
    _imagery = _fcr;
};
((_heli getVariable ["fza_mpd_looks", []]) param [_side, [1, false]]) params [["_light", 1, [0]], ["_mono", false, [false]]];
private _gain = ([1, 0.55] select (_symb == 1)) * _light;
if (_knob < 0) then {_gain = _gain * (1 + 0.75 * _knob)};
private _tint = [[1, 1, 1], [0.35, 1, 0.35]] select (_mono || {_color == 1});
private _liftAlpha = 0.3 * (_knob max 0) * _light;

// The native pages' display has a browser of its own for it
private _browser = _display displayCtrl 386;
private _fcrTint = _tint apply {_x * _gain};
private _fcrLift = _liftAlpha;
if (isNull _browser) then {
    // An HTML page is dimmed and made green as a whole (fza_mpd_fnc_viewHtmlLook)
    _browser = _display displayCtrl 369;
    _fcrTint = ([_tint, [0, 1, 0]] select _mono) apply {_x * _gain / _light};
    _fcrLift = _liftAlpha / _light;
};
private _fcrShown = [_heli, _browser, _imagery, _view, _fcrTint, _fcrLift] call fza_mpd_fnc_videoFcr;

if (_target == "") exitWith {
    if (ctrlShown _group) then {_group ctrlShow false};
    _fcrShown call _result
};

private _picture = _group controlsGroupCtrl 381;
private _lift    = _group controlsGroupCtrl 382;
private _texture = [_target] call fza_ihadss_fnc_r2tTexture;

private _scale = 1;
if (_target == "fza_ah64_tadscam_flir") then {
    private _mode = _heli getVariable ["fza_ihadss_tadsOpticsMode", _heli getTurretOpticsMode [0]];
    _scale = TADS_FLIR_SCALE(_mode);
};

private _key = [_texture, _view, _tint, _gain, _liftAlpha, _scale];
if ((_group getVariable ["fza_mpd_videoKey", []]) isNotEqualTo _key) then {
    _group setVariable ["fza_mpd_videoKey", _key];
    _picture ctrlSetText _texture;
    private _aspect = missionNamespace getVariable ["fza_ihadss_screenAspect", 16 / 9];
    private _h      = [1 / (4 / 3 * 0.95), 1 / (4 / 3 * 0.75), 2 / (4 / 3 * 0.95)] select _view;
    private _w      = _h * _aspect;
    private _y      = (1 - _h) / 2 - MPD_VIDEO_RAISE / 480;
    // The FLIR's zoom is drawn larger, and cropped by the group to where the picture is otherwise, between WIDE's bars
    private _top    = _y max 0;
    _group ctrlSetPosition [0, _top, 1, ((_y + _h) min 1) - _top];
    _group ctrlCommit 0;
    private _rect   = [(1 - _w * _scale) / 2, _y + _h * (1 - _scale) / 2 - _top, _w * _scale, _h * _scale];
    _picture ctrlSetPosition _rect;
    _picture ctrlSetTextColor ((_tint apply {_x * _gain}) + [1]);
    _picture ctrlCommit 0;
    _lift ctrlSetPosition _rect;
    _lift ctrlSetTextColor [1, 1, 1, _liftAlpha];
    _lift ctrlCommit 0;
};
if !(ctrlShown _group) then {_group ctrlShow true};
true call _result
