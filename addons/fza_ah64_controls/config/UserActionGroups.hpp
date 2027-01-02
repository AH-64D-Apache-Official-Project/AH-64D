#define QUOTE(x) #x
#undef COCKPIT_CONTROL
#define COCKPIT_CONTROL(pilot_mempoint, gunner_mempoint, system, system_name, control, sensitivity, control_name, moving_point) \
    QUOTE(fza_ah64_cockpit_##system##_##control)
#undef COCKPIT_CONTROL_SEP
#define COCKPIT_CONTROL_SEP() ,
class UserActionGroups {
    class fza_ah64 {// unique classname for your category
        name = "$STR_FZA_AH64_OFFICIAL_PROJECT"; // display name of your category
        group[] = {
            "fza_ah64_v30_sightSelectHMD",
            "fza_ah64_v30_sightSelectTADS",
            "fza_ah64_v30_sightSelectFCR",
            "fza_ah64_v30_sightSelectLink",
            "fza_ah64_sightSlave",
            "fza_ah64_nvsSelectPnvs",
            "fza_ah64_nvsSelectTads",
            "fza_ah64_symbologySelectUp",
            "fza_ah64_symbologySelectDown",
            "fza_ah64_symbologySelectPress",
            "fza_ah64_laserDesig",
            "fza_ah64_fcrSingleScan",
            "fza_ah64_fcrContinuousScan",
            "fza_ah64_cpgStoreUpdate",
            "fza_ah64_missileAdvance",
            "fza_ah64_wasGun",
            "fza_ah64_wasRkt",
            "fza_ah64_wasMsl",
            "fza_ah64_fcrModeGTM",
            "fza_ah64_fcrModeRMAP",
            "fza_ah64_fcrModeATM",
            "fza_ah64_fcrModeTPM",
            "fza_ah64_fcrScanSize_W",
            "fza_ah64_fcrScanSize_M",
            "fza_ah64_fcrScanSize_N",
            "fza_ah64_fcrScanSize_Z",
            "fza_ah64_fcrCued",
            "fza_ah64_flare",
            "fza_ah64_chaffConsent",
            "fza_ah64_tadsLHGFov_W",
            "fza_ah64_tadsLHGFov_M",
            "fza_ah64_tadsLHGFov_N",
            "fza_ah64_tadsLHGFov_Z",
            "fza_ah64_SensorSelect_FLIR",
            "fza_ah64_SensorSelect_DTV",
            "fza_ah64_SensorSelect_DVO",
            "fza_ah64_tadsLHGLmc",
            "fza_ah64_collectiveEmergJett",
            "fza_ah64_lstAuto",
            "fza_ah64_lstOff",
            "fza_ah64_lstManual",
            "fza_ah64_iatEngage",
            "fza_ah64_iatOffset",
            "fza_ah64_iatPolarityWhite",
            "fza_ah64_iatPolarityAuto",
            "fza_ah64_iatPolarityBlack",
            "fza_ah64_flashlight",
            "fza_ah64_commsRadio",
            "fza_ah64_commsIcs",
            "fza_ah64_commsRtsNext",
            "fza_ah64_commsRtsPrevious",
            "fza_ah64_commsIdmUp",
            "fza_ah64_commsIdmDown",
            "fza_ah64_commsRtsVhf",
            "fza_ah64_commsRtsUhf",
            "fza_ah64_commsRtsFm1",
            "fza_ah64_commsRtsFm2",
            "fza_ah64_commsMonitorVhf",
            "fza_ah64_commsMonitorUhf",
            "fza_ah64_commsMonitorFm1",
            "fza_ah64_commsMonitorFm2",
            "fza_ah64_commsLast",
            "fza_ah64_commsGuard",
            "fza_ah64_radialMenu",
            "fza_ah64_radialUp",
            "fza_ah64_radialDown",
            "fza_ah64_radialLeft",
            "fza_ah64_radialRight",
            "fza_ah64_mpdCursorUp",
            "fza_ah64_mpdCursorDown",
            "fza_ah64_mpdCursorLeft",
            "fza_ah64_mpdCursorRight",
            "fza_ah64_mpdCursorEnter",
            "fza_ah64_mpdCursorDisplaySelect"
        };
    };
    class fza_ah64_cockpit {
        name = "$STR_FZA_AH64_COCKPIT_CONTROLS";
        group[] = {
            #include "\fza_ah64_controls\headers\controls.hpp"
        };
    };

    class fza_ah64_minigames
    {
        name = "$STR_FZA_AH64_MINIGAMES";
        group[] = {
            "fza_minigame_up",
            "fza_minigame_down",
            "fza_minigame_left",
            "fza_minigame_right",
            "fza_minigame_fire"
        };
    };
};
