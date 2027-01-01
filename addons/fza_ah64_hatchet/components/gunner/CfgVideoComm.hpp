#pragma hemtt suppress pw3_padded_arg file

// The inner knob of a pair is listed first: the first within reach is the one used
CFG_KNOB(VideoIhadssBrt, "cpg_ihadss_brt", "$STR_FZA_AH64_VIDEO_IHADSS_BRT", 0.013, 0.05);
CFG_KNOB(VideoIhadssCon, "cpg_ihadss_con", "$STR_FZA_AH64_VIDEO_IHADSS_CON", 0.013, 0.05);
CFG_KNOB(VideoSymBrt, "cpg_sym_brt", "$STR_FZA_AH64_VIDEO_SYM_BRT", 0.013, 0.05);
CFG_KNOB(CommMaster, "cpg_comm_master", "$STR_FZA_AH64_COMM_MASTER", 0.015, 0.05);
CFG_KNOB(CommRlwr, "cpg_comm_rlwr", "$STR_FZA_AH64_COMM_RLWR", 0.015, 0.05);
CFG_KNOB(CommVhf, "cpg_comm_vhf", "$STR_FZA_AH64_COMM_VHF", 0.015, 0.05);
CFG_KNOB(CommUhf, "cpg_comm_uhf", "$STR_FZA_AH64_COMM_UHF", 0.015, 0.05);
CFG_KNOB(CommFm1, "cpg_comm_fm1", "$STR_FZA_AH64_COMM_FM1", 0.015, 0.05);
CFG_KNOB(CommFm2, "cpg_comm_fm2", "$STR_FZA_AH64_COMM_FM2", 0.015, 0.05);
CFG_LEVER(CommIcs, "cpg_comm_ics", "$STR_FZA_AH64_COMM_ICS", 0.015, 3, ARR_3(0, 0.5, 1), ARR_3("$STR_FZA_AH64_ICS_PTT", "$STR_FZA_AH64_ICS_VOX", "$STR_FZA_AH64_ICS_HOT_MIC"));
CFG_BUTTON_DOWN(CommSqlVhf, "cpg_comm_sql_vhf", "$STR_FZA_AH64_COMM_SQL_VHF", 0.012, [ARR_3(_this#0, 'SquelchVhf', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlUhf, "cpg_comm_sql_uhf", "$STR_FZA_AH64_COMM_SQL_UHF", 0.012, [ARR_3(_this#0, 'SquelchUhf', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlFm1, "cpg_comm_sql_fm1", "$STR_FZA_AH64_COMM_SQL_FM1", 0.012, [ARR_3(_this#0, 'SquelchFm1', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlFm2, "cpg_comm_sql_fm2", "$STR_FZA_AH64_COMM_SQL_FM2", 0.012, [ARR_3(_this#0, 'SquelchFm2', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");

// Beside the up-front display
CFG_BUTTON_DOWN(UfdIdmUp, "ctrlref_g_ufd_idm_up", "$STR_FZA_AH64_COMMS_IDM_UP", 0.0075, [ARR_3(_this#0, 'IdmUp', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdIdmDown, "ctrlref_g_ufd_idm_dn", "$STR_FZA_AH64_COMMS_IDM_DOWN", 0.0075, [ARR_3(_this#0, 'IdmDown', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdRts, "ctrlref_g_ufd_rts", "$STR_FZA_AH64_COMMS_RTS_NEXT", 0.01, [ARR_3(_this#0, 'RtsNext', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdLast, "ctrlref_g_ufd_last", "$STR_FZA_AH64_COMMS_LAST", 0.01, [ARR_3(_this#0, 'Last', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
