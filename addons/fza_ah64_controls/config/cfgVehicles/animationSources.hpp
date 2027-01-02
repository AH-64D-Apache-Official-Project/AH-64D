class AnimationSources
{
    //Tail wheel swivel, degrees: driven by HeliSim Core's suspension (Wheels animationSource)
    class tailWheelCastor
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0;
    };
    //Strut stroke, 0 extended to 1 static: driven by HeliSim Core's suspension (Wheels compressionSource)
    class gearRight
    {
        source = "user";
        initPhase = 1;
        animPeriod = 0;
    };
    class gearLeft: gearRight {};
    class gearTail: gearRight {};
    ////////CONTROLS///////
    class plt_cyclic_pitch
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0;
    };
    class plt_cyclic_bank
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0;
    };
    class plt_collective
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0;
    };
    ////////ROTOR///////
    //Driven by fza_anim_fnc_rotorSpin. animPeriod of the spin sources is seconds per revolution at 100% Nr
    class mainRotorRPMUser
    {
        source = "user";
        initPhase = 0;
        animPeriod = 1;
    };
    class rotorHUser
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.2076;
    };
    class rotorVUser
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.0465;
    };
    ////////RADAR///////
    class fcr_enable
    {
        displayName = "$STR_FZA_AH64_MOUNT_FCR";
        author = "$STR_FZA_AH64_DEVELOPMENT_TEAM";
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    class longbow
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    class Plt_flood
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    class cpg_flood
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    //Formation lights 0-1 (fza_light_fnc_controller)
    class light_form
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    //0 with the fin shot off
    class light_fin: light_form {initPhase = 1;};
    class landing_light
    {
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    class msn_equip_american
    {
        source = "user";
        initPhase = 1;
        animPeriod = 0.001;
        onPhaseChanged = "if (_this#1 == 1) then {_this#0 animateSource [""msn_equip_british"", 0];};";//Future Note:force deselect all other ase equipment upon Amerian == 1
    };
    class msn_equip_british
    {
        displayName = "$STR_FZA_AH64_MOUNT_BRITISH_MISSION_EQUIPMENT";
        author = "$STR_FZA_AH64_DEVELOPMENT_TEAM";
        source = "user";
        forceAnimatePhase = 1;
        onPhaseChanged = "if (_this#1 == 0) then {_this#0 animateSource [""msn_equip_american"", 1];};[_this#0, _this # 1] remoteExec [""fza_ase_fnc_swapFlares"", _this#0];";//Future Note:force deselect all other ase equipment upon british == 1
        forceAnimate[] = {"msn_equip_american", 0,"fcr_enable", 1};
        initPhase = 0;
        animPeriod = 0.001;
    };
    class mast
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=1;
    };
    class magazine_set_1200
    {
        displayName = "$STR_FZA_AH64_SWAP_IAFS";
        author = "$STR_FZA_AH64_DEVELOPMENT_TEAM";
        onPhaseChanged = "_this call fza_fnc_weaponSwapM230Mag";
        source = "user";
        initPhase = 0;
        animPeriod = 0.001;
    };
    class hstab
    {
        source = "user";
        animPeriod = 0.01;
        initPhase  = -5.5;
    };
    //Damage - 1 present, 0 gone
    class blade1_blur
    {
        source = "user";
        animPeriod = 0.001;
        initPhase = 1;
    };
    class blade2_blur: blade1_blur {};
    class blade3_blur: blade1_blur {};
    class blade4_blur: blade1_blur {};
    class tblade1_blur: blade1_blur {};
    class tblade2_blur: blade1_blur {};
    class tblade3_blur: blade1_blur {};
    class tblade4_blur: blade1_blur {};
    class blade1_still: blade1_blur {};
    class blade2_still: blade1_blur {};
    class blade3_still: blade1_blur {};
    class blade4_still: blade1_blur {};
    class tblade1_still: blade1_blur {};
    class tblade2_still: blade1_blur {};
    class tblade3_still: blade1_blur {};
    class tblade4_still: blade1_blur {};
    class pnvs
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    class pnvs_vert
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    // The TADS turned as a night vision sensor, added to the turret's own angles (fza_ihadss_fnc_tadsNvsControl); 0 otherwise
    class tads_nvs_tur
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    class tads_nvs
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    class tads_stow
    {
        source = "user";
        animPeriod = 1;
        initPhase  = 1;
        onPhaseChanged = "[_this # 0, ""fza_ah64_tadsStow"", ""tads_stow""] call fza_fnc_animReset";
    };
    class m230_recoil
    {
        source = "reload";
        weapon = "fza_m230";
    };
    class mainTurret
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class maingun
    {
        source = "user";
        animPeriod = 0.1;
        initPhase  = 0.298;
    };
    class pylon1
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0.5;
    };
    class pylon2
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0.5;
    };
    class pylon3
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0.5;
    };
    class pylon4
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0.5;
    };
    class swashplate_up_tns
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swashplate_up_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swashplate_up_bank
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swashplate_dn_tns
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swashplate_dn_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swashplate_dn_bank
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class mr_act_tns
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm1
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm1_t
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm2
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm3
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm3_t
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class swup_arm4
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class trsw
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class tr_blade1_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class tr_blade2_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class tr_blade3_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class tr_blade4_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade1_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade1_flap
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade2_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade2_flap
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade3_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade3_flap
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade4_pitch
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    class blade4_flap
    {
        source = "user";
        animPeriod = 0.1;
        initPhase=0;
    };
    //////weapons///////////
    class pod_m260_1
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class pod_m260_2
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class pod_m260_3
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class pod_m260_4
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class rail_m299_1
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class rail_m299_2
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class rail_m299_3
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class rail_m299_4
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    ////////////////////////////////
    ///////////COCKPIT//////////////
    ////////////////////////////////
    class plt_eng1_start
    {
        source = "user";
        animPeriod = 0.15;
        initPhase = 0.5;
        sound = "eng1_start_sound";
    };
    class plt_eng2_start
    {
        source = "user";
        animPeriod = 0.15;
        initPhase = 0.5;
        sound = "eng2_start_sound";
    };
    class plt_rtrbrake
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
        onPhaseChanged = "[_this # 0, ""fza_ah64_rtrbrake"", ""plt_rtrbrake""] call fza_fnc_animReset";
    };
    //1 = set, as modelled and as the aircraft is shut down. Follows the HeliSim parkBrake control.
    class parkBrakeHandle
    {
        source = "user";
        animPeriod = 0.3;
        initPhase=1;
        onPhaseChanged = "[_this # 0, ""bmkhs_parkBrakeVal"", ""parkBrakeHandle""] call fza_fnc_animReset";
    };
    //Lighting, video, MPD and communication panels: the phase is the setting, 0-1 over a knob's travel, up 1 for a lever
    class plt_anticollision
    {
        source = "user";
        animPeriod = 0.001;
        initPhase = 0.5;
    };
    class plt_extlt_nav: plt_anticollision {initPhase = 0.5;};
    class plt_extlt_form: plt_anticollision {initPhase = 0;};
    class plt_flood_knob: plt_anticollision {initPhase = 0;};
    class cpg_flood_knob: plt_anticollision {initPhase = 0;};
    class plt_primary_knob: plt_anticollision {initPhase = 0;};
    class cpg_primary_knob: plt_anticollision {initPhase = 0;};
    class plt_stbyinst_knob: plt_anticollision {initPhase = 0;};
    class plt_ihadss_brt: plt_anticollision {initPhase = 1;};
    class plt_ihadss_con: plt_anticollision {initPhase = 0.78;};
    class plt_sym_brt: plt_anticollision {initPhase = 1;};
    class plt_lmpd_brt: plt_anticollision {initPhase = 1;};
    class plt_lmpd_vid: plt_anticollision {initPhase = 0.5;};
    class plt_lmpd_mode: plt_anticollision {initPhase = 0;};
    class plt_rmpd_brt: plt_anticollision {initPhase = 1;};
    class plt_rmpd_vid: plt_anticollision {initPhase = 0.5;};
    class plt_rmpd_mode: plt_anticollision {initPhase = 0;};
    class plt_comm_master: plt_anticollision {initPhase = 0.6;};
    class plt_comm_rlwr: plt_anticollision {initPhase = 1;};
    class plt_comm_vhf: plt_anticollision {initPhase = 0.9;};
    class plt_comm_uhf: plt_anticollision {initPhase = 0.9;};
    class plt_comm_fm1: plt_anticollision {initPhase = 0.9;};
    class plt_comm_fm2: plt_anticollision {initPhase = 0.9;};
    class plt_comm_ics: plt_anticollision {initPhase = 1;};
    class plt_comm_sql_vhf: plt_anticollision {initPhase = 0;};
    class plt_comm_sql_uhf: plt_anticollision {initPhase = 0;};
    class plt_comm_sql_fm1: plt_anticollision {initPhase = 0;};
    class plt_comm_sql_fm2: plt_anticollision {initPhase = 0;};
    class cpg_ihadss_brt: plt_anticollision {initPhase = 1;};
    class cpg_ihadss_con: plt_anticollision {initPhase = 0.78;};
    class cpg_sym_brt: plt_anticollision {initPhase = 1;};
    class cpg_lmpd_brt: plt_anticollision {initPhase = 1;};
    class cpg_lmpd_vid: plt_anticollision {initPhase = 0.5;};
    class cpg_lmpd_mode: plt_anticollision {initPhase = 0;};
    class cpg_rmpd_brt: plt_anticollision {initPhase = 1;};
    class cpg_rmpd_vid: plt_anticollision {initPhase = 0.5;};
    class cpg_rmpd_mode: plt_anticollision {initPhase = 0;};
    class cpg_comm_master: plt_anticollision {initPhase = 0.6;};
    class cpg_comm_rlwr: plt_anticollision {initPhase = 1;};
    class cpg_comm_vhf: plt_anticollision {initPhase = 0.9;};
    class cpg_comm_uhf: plt_anticollision {initPhase = 0.9;};
    class cpg_comm_fm1: plt_anticollision {initPhase = 0.9;};
    class cpg_comm_fm2: plt_anticollision {initPhase = 0.9;};
    class cpg_comm_ics: plt_anticollision {initPhase = 1;};
    class cpg_comm_sql_vhf: plt_anticollision {initPhase = 0;};
    class cpg_comm_sql_uhf: plt_anticollision {initPhase = 0;};
    class cpg_comm_sql_fm1: plt_anticollision {initPhase = 0;};
    class cpg_comm_sql_fm2: plt_anticollision {initPhase = 0;};
    class plt_firesw
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0.5;
    };
    class cpg_firesw
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0.5;
    };
    class plt_nvsmode
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class cpg_nvsmode
    {
        source = "user";
        animPeriod = 0.001;
        initPhase=0;
    };
    class plt_eng1_throttle
    {
        source = "user";
        animPeriod = 1;
        initPhase=0;
        onPhaseChanged = "[_this # 0, ""fza_ah64_powerLever1"", ""plt_eng1_throttle""] call fza_fnc_animReset";
    };
    class plt_eng2_throttle
    {
        source = "user";
        animPeriod = 1;
        initPhase=0;
        onPhaseChanged = "[_this # 0, ""fza_ah64_powerLever2"", ""plt_eng2_throttle""] call fza_fnc_animReset";
    };
    //////////////DOORS//////////////////
    class pdoor
    {
        displayName = "$STR_FZA_AH64_TOGGLE_PILOT_DOOR";
        author = "$STR_FZA_AH64_DEVELOPMENT_TEAM";
        source = "user";
        animPeriod = 1;
        initPhase=0;
    };
    class gdoor
    {
        displayName = "$STR_FZA_AH64_TOGGLE_GUNNER_DOOR";
        author = "$STR_FZA_AH64_DEVELOPMENT_TEAM";
        source = "user";
        animPeriod = 1;
        initPhase=0;
    };
    ///////////////ADS//////////////////
    class l_ads_p
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    class l_ads_b : l_ads_p
    {
        source = "user";
    };
    class r_ads_p
    {
        source = "user";
        animPeriod = 0.01;
        initPhase=0;
    };
    class r_ads_b : r_ads_p
    {
        source = "user";
    };
};
