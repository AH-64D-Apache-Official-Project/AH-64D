// Pylons set to the pilot's station are put on the gunner's in the mission itself (fza_weapons_fnc_edenPylonTurrets)
class Cfg3DEN {
    class EventHandlers {
        class fza_ah64_weapons {
            onMissionLoad = "[] call fza_weapons_fnc_edenPylonTurrets";
            onBeforeMissionPreview = "[] call fza_weapons_fnc_edenPylonTurrets";
            onMissionSave = "[] call fza_weapons_fnc_edenPylonTurrets";
            onMissionAutosave = "[] call fza_weapons_fnc_edenPylonTurrets";
        };
    };
};
