#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_dms\headers\constants.h"
#include "\fza_ah64_comms\headers\comms.h"
params["_heli", "_mpdIndex", "_state", "_persistState"];

// Point altitudes read like the aircraft's barometric altitude
private _altBase = [_heli] call fza_dms_fnc_pointAltitudeBase;

#define SCALE_METERS_FEET 3.28084

private _pageType = _state get "pageType";
private _pageNumber = _state get "pageNumber";
private _pageNumberMax = _state get "pageNumberMax";
private _pointselected = _state get "PointSelected";
private _shotatdel = _state get "shotatdel";
private _pointsArray = [];

for "_i" from 2 to 19 do {
    _heli setUserMFDText[MFD_INDEX_OFFSET(_i), ""];
};

_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_POINT), _pointselected];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_SHOTDEL), _shotatdel];

switch (_pageType) do {
    case 1;
    case 2;
    case 5: {
        _heli setUserMFDValue[MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_TYPE), _pageType];
        private _posHeli = getPos _heli;
        private _variable = _heli getVariable (switch (_pageType) do {
            case 1: {"fza_dms_waypointsHazards"};
            case 2: {"fza_dms_controlMeasures"};
            case 5: {"fza_dms_targetsThreats"};
        });

        // Only the points stored in the file, six to a page; the page and the line selected are held within them as
        // points are added and deleted
        private _points = _variable select {_x isNotEqualTo -1};
        _pageNumberMax = (ceil (count _points / 6)) max 1;
        _state set ["pageNumberMax", _pageNumberMax];
        if (_pageNumber > _pageNumberMax) then {
            _pageNumber = _pageNumberMax;
            _state set ["pageNumber", _pageNumber];
        };
        private _pagePoints = _points select [(_pageNumber - 1) * 6, 6];
        // The point ids on the lines, for the point select buttons (fza_mpd_fnc_pageCOORDHandleControl)
        _state set ["pagePoints", _pagePoints apply {_x # POINT_GET_ID}];
        if (_pointselected > count _pagePoints) then {
            _pointselected = -1;
            _state set ["PointSelected", -1];
            _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_POINT), -1];
        };

        {
            private _i = _forEachIndex;
            private _pointInfo = _x;
            private _mfdTextIndex = (_i * 3 + 3);
            _pointInfo params ["_MPD_POSMODE_WORLD", "_armaPos", "_freeText", "_type","_id","_ident","_gridCoord","_latLong", "_altMSL"];

            if ((_i + 1) != _pointselected) then {
                _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex), format["%1 %2 %3 W84 47 13S FU %4 %5 %6 FT", (_id call fza_dms_fnc_pointToString), _ident, [_freeText, 3] call fza_fnc_padString, _gridCoord select [0,4], _gridCoord select [4,4], [(_altMSL * SCALE_METERS_FEET + _altBase) toFixed 0, 5] call fza_fnc_padString]];
            } else {
                //Line 1
                private _dstToWpt_m  = _armaPos distance2D _posHeli;
                private _heliVel_mps = vectorMagnitude velocity _heli;
                private _timeToWpt   = "99:99:99";
                private _arriveAtWpt = "99:99:99";
                if (_heliVel_mps > 0.514) then { //>1kt (0.514m/s)
                    private _timeToWpt_sec = _dstToWpt_m / _heliVel_mps;
                    _timeToWpt   = [_timeToWpt_sec, "HH:MM:SS"] call BIS_fnc_secondsToString;
                    _arriveAtWpt = [dayTime + (_timeToWpt_sec / 3600), "HH:MM:SS"] call BIS_fnc_timeToString;
                };
                private _line1 = format["    %1 %2 %3 ETE %4 ETA %5L  ",(_id call fza_dms_fnc_pointToString), _ident, [_freeText, 3] call fza_fnc_padString, _timeToWpt, _arriveAtWpt];
                //line 2
                private _hdg          = (_heli getDir _armaPos) toFixed 0;
                private _dstToWpt_km  = (_armaPos distance2D _posHeli) * 0.001;
                private _line2 = format[" %1 W84 47 13S FU  %2 %3 %4° %5 KM   ",(_id call fza_dms_fnc_pointToString), _gridCoord select [0,4], _gridCoord select [4,4], _hdg,[_dstToWpt_km, 2, 1] call CBA_fnc_formatNumber];
                //line 3
                private _dstToWpt_nm  = (_armaPos distance2D _posHeli) * 0.000539957;
                private _line3 = format["   %1 %2 FT %3 NM ", _latLong, [[(_altMSL) * SCALE_METERS_FEET + _altBase,0,0] call CBA_fnc_formatNumber, 5] call fza_fnc_padString, [_dstToWpt_nm,2,1] call CBA_fnc_formatNumber];

                _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex - 1), _line1];
                _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex),     _line2];
                _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex + 1), _line3];
            };
        } forEach _pagePoints;
    };
    case 3;
    case 4: {
        _heli setUserMFDValue[MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_TYPE), _pageType];
        _state set ["pagePoints", []];
        // Every line or area in the file, three to a page, empty ones as blank data: the number and ident, then a row
        // for each point's grid and altitude
        private _list = _heli getVariable [["fza_dms_lines", "fza_dms_areas"] select (_pageType == 4), []];
        _pageNumberMax = (ceil (count _list / 3)) max 1;
        _state set ["pageNumberMax", _pageNumberMax];
        if (_pageNumber > _pageNumberMax) then {
            _pageNumber = _pageNumberMax;
            _state set ["pageNumber", _pageNumber];
        };
        private _first = (_pageNumber - 1) * 3;
        {
            private _row = _forEachIndex * 6 + 2;
            private _number = [_first + _forEachIndex + 1, 2] call CBA_fnc_formatNumber;
            if (_x isEqualTo -1) then {
                for "_k" from 0 to 3 do {
                    private _head = [_number + " AAAAA ", "         "] select (_k > 0);
                    _heli setUserMFDText [MFD_INDEX_OFFSET(_row + _k), _head + "AAA 00 00A AA 0000 0000 00000 FT"];
                };
                continue;
            };
            _x params ["_ident", "_pts"];
            {
                private _grid = [_x] call fza_dms_fnc_posToGrid;
                private _head = [_number + " " + ([_ident, 5, true] call fza_fnc_padString) + " ", "         "] select (_forEachIndex > 0);
                _heli setUserMFDText [MFD_INDEX_OFFSET(_row + _forEachIndex), format ["%1W84 47 13S FU %2 %3 %4 FT", _head, _grid select [0, 4], _grid select [4, 4], [((_x # 2) * SCALE_METERS_FEET + _altBase) toFixed 0, 5] call fza_fnc_padString]];
            } forEach _pts;
        } forEach (_list select [_first, 3]);
    };
    case 6: {
        _heli setUserMFDValue[MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_TYPE), 6];
        // Those in the file, this aircraft's own first, each with its slot's number
        private _shots = [];
        {
            if (_x isNotEqualTo -1) then {_shots pushBack [_forEachIndex + 1, _x]};
        } forEach (_heli getVariable ["fza_dms_shotAt", []]);
        _pageNumberMax = (ceil (count _shots / 6)) max 1;
        _state set ["pageNumberMax", _pageNumberMax];
        if (_pageNumber > _pageNumberMax) then {
            _pageNumber = _pageNumberMax;
            _state set ["pageNumber", _pageNumber];
        };

        {
            _x params ["_number", "_shot"];
            _shot params ["", "_ident", "_missileType", "_triggerTime", "_shotPos", "_ind"];
            private _mfdTextIndex = _forEachIndex * 3 + 2;
            private _shotGrid = [_shotPos] call fza_dms_fnc_posToGrid;
            _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex), [[format["%1     %2 %3L %4", ([_number, 2] call CBA_fnc_formatNumber), [_missileType, 3, true] call fza_fnc_padString, _triggerTime, _ind], 28, true] call fza_fnc_padString, 29] call fza_fnc_padString];
            _heli setUserMFDText[MFD_INDEX_OFFSET(_mfdTextIndex + 1), [format["W84 47 13S FU %1 %2", _shotGrid select [0,4], _shotGrid select [4,4]], 28] call fza_fnc_padString];
            _pointsArray pushBack [MPD_POSMODE_SCREEN, [0.35,(0.20 + (0.1185 * _forEachIndex)),0], "", POINT_TYPE_FCR, _forEachIndex, _ident];
        } forEach (_shots select [(_pageNumber - 1) * 6, 6]);
    };
    case 7: {
        _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_PAGE_TYPE), 7];
        _state set ["pageNumberMax", 1];
        private _type = _state getOrDefault ["farmType", 1];
        _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_FARM_TYPE), _type];
        _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COORD_FARM_OPEN), _state getOrDefault ["farmOpen", 0]];
        _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_COORD_FARM_TYPE), ["BASIC", "PP", "EXPEN", "MSL"] # (_type - 1)];

        // The open TYPE list has the page to itself
        if (_state getOrDefault ["farmOpen", 0] == 1) exitWith {};

        // A line of the table, 38 characters: [text or number, width, spaces after] for each column, a number under 0 being none
        private _line = {
            [(_this apply {
                _x params ["_value", "_width", ["_after", 0]];
                private _shown = if (_value isEqualType "") then {
                    [_value, _width, true] call fza_fnc_padString
                } else {
                    [if (_value < 0) then {"NA"} else {_value toFixed 0}, _width] call fza_fnc_padString
                };
                _shown + ("  " select [0, _after])
            }) joinString " ", 38, true] call fza_fnc_padString
        };
        private _titles = [
            [["FUEL", 4], [" GUN", 4], ["RKT", 3], ["RF", 2], ["SAL", 3]],
            [["PRESENT POSITION", 16], ["  ALT", 5]],
            [["FLARE", 5], ["CHAFF", 5], ["OTHER", 5]],
            [["TOT", 3], ["RF", 2], ["SAL1", 4], ["SAL2", 4], ["OTHER", 5]]
        ] # (_type - 1);
        _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_COORD_LINE_0), ([[" C/S", 5], ["  TIME", 9]] + _titles) call _line];
        {
            private _slot = MFD_TEXT_COORD_LINE_1 + 2 * _forEachIndex;
            private _pos = _x # FARM_POS;
            private _columns = switch (_type) do {
                case 1: {
                    private _sal = if ((_x # FARM_SAL1) < 0) then {-1} else {(_x # FARM_SAL1) + (_x # FARM_SAL2)};
                    [[_x # FARM_FUEL, 4], [_x # FARM_GUN, 4], [_x # FARM_RKT, 3], [_x # FARM_RF, 2], [_sal, 3]]
                };
                case 2: {
                    private _grid = [_pos] call fza_dms_fnc_posToGrid;
                    _heli setUserMFDText [MFD_INDEX_OFFSET(_slot + 1), [["", 5], ["", 9], [[_pos] call fza_dms_fnc_posToLatLong call fza_dms_fnc_latLongToString, 22]] call _line];
                    [[format ["13S FU %1 %2", _grid select [0, 4], _grid select [4, 4]], 16], [(_pos # 2) * SCALE_METERS_FEET + _altBase max 0, 5]]
                };
                case 3: {[[_x # FARM_FLARE, 4, 1], [_x # FARM_CHAFF, 4, 1], [0, 3, 2]]};
                case 4: {
                    private _missiles = [_x # FARM_RF, _x # FARM_SAL1, _x # FARM_SAL2, _x # FARM_OTHER];
                    private _total = 0;
                    {_total = _total + _x} forEach _missiles;
                    [[if (_missiles # 0 < 0) then {-1} else {_total}, 3], [_missiles # 0, 2], [_missiles # 1, 3, 1], [_missiles # 2, 3, 1], [_missiles # 3, 3, 2]]
                };
            };
            _heli setUserMFDText [MFD_INDEX_OFFSET(_slot), ([[_x # FARM_CALLSIGN, 5], [(_x # FARM_TIME) + "L", 9]] + _columns) call _line];
        } forEach (_heli getVariable ["fza_comms_farm", []]);
    };
};
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_COORD_PAGENUM), format ["%1/%2", _state get "pageNumber", _state get "pageNumberMax"]];
[_heli, _pointsArray, _mpdIndex, 5000, [0.5, 0.87]] call fza_mpd_fnc_drawIcons;
