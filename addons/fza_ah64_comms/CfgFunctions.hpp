#define R recompile = 1
class CfgFunctions
{
    class fza_ah64_comms {
        tag="fza_comms";
        class functions {
            file = "\fza_ah64_comms\functions";
            class control{R;};
            class crewUpdate{R;};
            class keyWatch{R;};
            class notice{R;};
            class postInit{R;};
            class seatLeft{R;};
            class ufdUpdate{R;};
        };
        class acre {
            file = "\fza_ah64_comms\functions\acre";
            class acreCall{R;};
            class acreChannel{R;};
            class acreField{R;};
            class acreFind{R;};
            class acreIntercom{R;};
            class acreLeft{R;};
            class acreMatch{R;};
            class acrePreset{R;};
            class acreRadio{R;};
            class acreReady{R;};
            class acreSync{R;};
            class acreTalk{R;};
            class acreTried{R;};
            class acreTune{R;};
            class acreVolume{R;};
        };
        class directory {
            file = "\fza_ah64_comms\functions\directory";
            class aircraftInit{R;};
            class callSign{R;};
            class callSignShort{R;};
            class company{R;};
            class directory{R;};
            class subscriberId{R;};
            class member{R;};
            class memberDir{R;};
            class memberPlanned{R;};
            class memberSet{R;};
            class memberUpdate{R;};
            class side{R;};
            class subscriberIds{R;};
        };
        class dtc {
            file = "\fza_ah64_comms\functions\dtc";
            class dtcLoad{R;};
            class dtcRead{R;};
            class dtcWrite{R;};
        };
        class message {
            file = "\fza_ah64_comms\functions\message";
            class advisory{R;};
            class farm{R;};
            class inbox{R;};
            class missionFile{R;};
            class msgAck{R;};
            class msgAnswer{R;};
            class msgApply{R;};
            class msgDelete{R;};
            class msgHeard{R;};
            class msgInfo{R;};
            class msgReach{R;};
            class msgReceive{R;};
            class msgSend{R;};
            class msgStore{R;};
            class msgToStore{R;};
            class msgUpdate{R;};
            class sendNet{R;};
            class shots{R;};
            class subscribers{R;};
            class targets{R;};
            class team{R;};
            class textDraft{R;};
        };
        class mpd {
            file = "\fza_ah64_comms\functions\mpd";
            class mpdCell{R;};
            class mpdCells{R;};
            class mpdEntry{R;};
            class mpdId{R;};
            class mpdMember{R;};
            class mpdNotice{R;};
            class mpdPreset{R;};
            class subscriberControl{R;};
            class subscriberDraw{R;};
        };
        class net {
            file = "\fza_ah64_comms\functions\net";
            class memberFind{R;};
            class memberName{R;};
            class net{R;};
            class netBind{R;};
            class netLoad{R;};
            class netModem{R;};
            class netRole{R;};
            class netSet{R;};
            class suffix{R;};
        };
        class preset {
            file = "\fza_ah64_comms\functions\preset";
            class preset{R;};
            class presetDefault{R;};
            class presetFm{R;};
            class presetItem{R;};
            class presetReplace{R;};
            class presetSet{R;};
            class presetShare{R;};
            class presetTuning{R;};
            class presetValues{R;};
        };
        class radio {
            file = "\fza_ah64_comms\functions\radio";
            class chatChannel{R;};
            class frequency{R;};
            class guard{R;};
            class idm{R;};
            class idmSelect{R;};
            class last{R;};
            class monitored{R;};
            class monitorToggle{R;};
            class power{R;};
            class powerSet{R;};
            class radio{R;};
            class rts{R;};
            class rtsSelect{R;};
            class squelch{R;};
            class squelchToggle{R;};
            class startPreset{R;};
            class tune{R;};
            class volume{R;};
        };
    };
};
#undef R
