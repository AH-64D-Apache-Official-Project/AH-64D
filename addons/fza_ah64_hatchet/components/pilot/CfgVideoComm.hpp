#pragma hemtt suppress pw3_padded_arg file

// The inner knob of a pair is listed first: the first within reach is the one used
CFG_KNOB(VideoIhadssBrt, "plt_ihadss_brt", "$STR_FZA_AH64_VIDEO_IHADSS_BRT", 0.009, 0.05);
CFG_KNOB(VideoIhadssCon, "plt_ihadss_con", "$STR_FZA_AH64_VIDEO_IHADSS_CON", 0.018, 0.05);
CFG_KNOB(VideoSymBrt, "plt_sym_brt", "$STR_FZA_AH64_VIDEO_SYM_BRT", 0.018, 0.05);
CFG_KNOB(CommMaster, "plt_comm_master", "$STR_FZA_AH64_COMM_MASTER", 0.015, 0.05);
CFG_KNOB(CommRlwr, "plt_comm_rlwr", "$STR_FZA_AH64_COMM_RLWR", 0.015, 0.05);
CFG_KNOB(CommVhf, "plt_comm_vhf", "$STR_FZA_AH64_COMM_VHF", 0.015, 0.05);
CFG_KNOB(CommUhf, "plt_comm_uhf", "$STR_FZA_AH64_COMM_UHF", 0.015, 0.05);
CFG_KNOB(CommFm1, "plt_comm_fm1", "$STR_FZA_AH64_COMM_FM1", 0.015, 0.05);
CFG_KNOB(CommFm2, "plt_comm_fm2", "$STR_FZA_AH64_COMM_FM2", 0.015, 0.05);
CFG_LEVER(CommIcs, "plt_comm_ics", "$STR_FZA_AH64_COMM_ICS", 0.015, 3, ARR_3(0, 0.5, 1), ARR_3("$STR_FZA_AH64_ICS_PTT", "$STR_FZA_AH64_ICS_VOX", "$STR_FZA_AH64_ICS_HOT_MIC"));
CFG_BUTTON_DOWN(CommSqlVhf, "plt_comm_sql_vhf", "$STR_FZA_AH64_COMM_SQL_VHF", 0.012, [ARR_3(_this#0, 'SquelchVhf', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlUhf, "plt_comm_sql_uhf", "$STR_FZA_AH64_COMM_SQL_UHF", 0.012, [ARR_3(_this#0, 'SquelchUhf', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlFm1, "plt_comm_sql_fm1", "$STR_FZA_AH64_COMM_SQL_FM1", 0.012, [ARR_3(_this#0, 'SquelchFm1', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");
CFG_BUTTON_DOWN(CommSqlFm2, "plt_comm_sql_fm2", "$STR_FZA_AH64_COMM_SQL_FM2", 0.012, [ARR_3(_this#0, 'SquelchFm2', true)] call fza_comms_fnc_control, "fza_ah64_switch_flip3");

// Beside the up-front display
CFG_BUTTON_DOWN(UfdIdmUp, "ctrlref_p_ufd_idm_up", "$STR_FZA_AH64_COMMS_IDM_UP", 0.0075, [ARR_3(_this#0, 'IdmUp', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdIdmDown, "ctrlref_p_ufd_idm_dn", "$STR_FZA_AH64_COMMS_IDM_DOWN", 0.0075, [ARR_3(_this#0, 'IdmDown', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdRts, "ctrlref_p_ufd_rts", "$STR_FZA_AH64_COMMS_RTS_NEXT", 0.01, [ARR_3(_this#0, 'RtsNext', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
CFG_BUTTON_DOWN(UfdLast, "ctrlref_p_ufd_last", "$STR_FZA_AH64_COMMS_LAST", 0.01, [ARR_3(_this#0, 'Last', true)] call fza_comms_fnc_control, "fza_ah64_button_click1");
