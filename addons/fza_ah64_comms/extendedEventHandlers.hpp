class Extended_PreInit_EventHandlers {
    class fza_ah64_comms {
        init = "call compile preprocessFileLineNumbers 'fza_ah64_comms\XEH_preInit.sqf';";
    };
};

class Extended_PostInit_EventHandlers {
    class fza_ah64_comms {
        init = "call fza_comms_fnc_postInit;";
    };
};

class Extended_InitPost_EventHandlers {
    class fza_ah64base {
        class fza_ah64_comms {
            init = "_this call fza_comms_fnc_aircraftInit;";
        };
    };
};

class Extended_GetOut_EventHandlers {
    class fza_ah64base {
        class fza_ah64_comms {
            getOut = "_this call fza_comms_fnc_seatLeft;";
        };
    };
};

class Extended_Killed_EventHandlers {
    class fza_ah64base {
        class fza_ah64_comms {
            killed = "[_this # 0, '', player] call fza_comms_fnc_seatLeft;";
        };
    };
};
