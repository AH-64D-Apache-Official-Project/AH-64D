/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_update

Description:
    Updates the MPDs inside the apache to show the correct visuals. Should be run regularly.

Parameters:
    _heli - the apache to show the correct values for.

Returns:
    Nothing.

Examples:
    --- Code
    [_heli] call fza_mpd_fnc_update
    ---

Author:
    mattysmith22
---------------------------------------------------------------------------- */
params ["_heli"];
#include "\fza_ah64_mpd\headers\mfdConstants.h"

private _acBusOn = _heli getVariable "bmkhs_acBusOn";

// The HTML pages that load ahead of being shown (fza_mpd_fnc_htmlPreload), until both MPDs have them
if !(_heli getVariable ["fza_mpd_htmlPreloaded", false]) then {
    _heli setVariable ["fza_mpd_htmlPreloaded", [_heli] call fza_mpd_fnc_htmlPreload];
};

// The screen's aspect for the sensor video (fza_ihadss_fnc_r2tTexture), measured here as the MPD displays cannot
fza_ihadss_screenAspect = (safeZoneW / pixelW) / (safeZoneH / pixelH);
{[_heli, _x] call fza_ihadss_fnc_tadsCamera} forEach ["fza_ah64_tadscam_dtv", "fza_ah64_tadscam_flir"];

private _lmpdCurr = [_heli, 0] call fza_mpd_fnc_currentPage;
private _rmpdCurr = [_heli, 1] call fza_mpd_fnc_currentPage;

if (_acBusOn && _lmpdCurr == "off") then {
    [_heli, 0, "eng"] call fza_mpd_fnc_setCurrentPage;
};
if (!_acBusOn && _lmpdCurr != "off") then {
    [_heli, 0, "off"] call fza_mpd_fnc_setCurrentPage;
};

if (_acBusOn && _rmpdCurr == "off") then {
    [_heli, 1, "dtu"] call fza_mpd_fnc_setCurrentPage;
};
if (!_acBusOn && _rmpdCurr != "off") then {
    [_heli, 1, "off"] call fza_mpd_fnc_setCurrentPage;
};

(_heli getVariable "fza_mpd_mpdState") # 0 params ["_lpage", "", "_ldrawFunc", "", "_lState", "_lPersistState"];
(_heli getVariable "fza_mpd_mpdState") # 1 params ["_rpage", "", "_rdrawFunc", "", "_rState", "_rPersistState"];

[_heli,0,_lState, _lPersistState get _lpage] call _ldrawFunc;
[_heli,1,_rState, _rPersistState get _rpage] call _rdrawFunc;

// The VIDEO page's underlay under a native page. A ui() display is not redrawn by itself: with the video shown, and for a
// moment after, so its page has cleared the FCR imagery, the display is redrawn (an HTML page's display is redrawn by
// fza_fcr_fnc_displayUiInit).
// The MPD's text boxes (its mask pass) are drawn only while there is video or map content under the page to hide.
{
    ((_heli getVariable "fza_mpd_mpdState") # _forEachIndex) params ["_page", "", "", "", "", "", "", "_usesIcons", "_htmlUrl"];
    private _video = false;
    if (_htmlUrl == "") then {
        private _display = (uiNamespace getVariable ["fza_mpd_display", createHashMap]) getOrDefault [_x, displayNull];
        if (isNull _display) exitWith {};
        _video = [_heli, _forEachIndex, _display, _page != "off"] call fza_mpd_fnc_videoApply;
        if (_video || {diag_tickTime - (_display getVariable ["fza_mpd_underlayTime", -1]) < 0.5}) then {displayUpdate _display};
    } else {
        // An HTML page with an underlay applies it when drawn
        private _ctrl = [_heli, _forEachIndex] call fza_mpd_fnc_htmlCtrl;
        _video = !isNull _ctrl && {(ctrlParent _ctrl) getVariable ["fza_mpd_underlayShown", false]};
    };
    _heli setUserMFDValue [[MFD_IND_MASK_L, MFD_IND_MASK_R] select _forEachIndex, BOOLTONUM (_video || _usesIcons == 1)];
} forEach ["left", "right"];

[_heli] call fza_mpd_fnc_cursorUpdate;
