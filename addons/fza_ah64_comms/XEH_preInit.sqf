#include "\fza_ah64_comms\headers\comms.h"

fza_comms_aircraft = [];
fza_comms_pilots   = createHashMap;
fza_comms_talking  = false;
fza_comms_intercomTalking = false;
fza_comms_keyGone  = [-1, -1];
fza_comms_seat     = [objNull, ""];
fza_comms_tuned    = [false, false, false, false];
fza_comms_tuneTurn = 0;
fza_comms_selectUntil = 0;
fza_comms_bindNext = 0;
fza_comms_pending  = [];
fza_comms_toneUntil = 0;
