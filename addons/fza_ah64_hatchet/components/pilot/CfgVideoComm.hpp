#pragma hemtt suppress pw3_padded_arg file

// The inner knob of a pair is listed first: the first within reach is the one used
CFG_KNOB(VideoIhadssBrt, "plt_ihadss_brt", "$STR_FZA_AH64_VIDEO_IHADSS_BRT", 0.009, 0.05);
CFG_KNOB(VideoIhadssCon, "plt_ihadss_con", "$STR_FZA_AH64_VIDEO_IHADSS_CON", 0.018, 0.05);
CFG_KNOB(VideoSymBrt, "plt_sym_brt", "$STR_FZA_AH64_VIDEO_SYM_BRT", 0.018, 0.05);
// CFG_KNOB(VideoFlirLvl, "plt_flir_lvl", "$STR_FZA_AH64_VIDEO_FLIR_LVL", 0.009, 0.05);
// CFG_KNOB(VideoFlirGain, "plt_flir_gain", "$STR_FZA_AH64_VIDEO_FLIR_GAIN", 0.018, 0.05);
// CFG_LEVER(VideoAcm, "plt_acm", "$STR_FZA_AH64_VIDEO_ACM", 0.018, 2, ARR_2(1, 0), ARR_2("$STR_FZA_AH64_LEVER_ON", "$STR_FZA_AH64_LEVER_OFF"));
CFG_KNOB(CommMaster, "plt_comm_master", "$STR_FZA_AH64_COMM_MASTER", 0.015, 0.05);
CFG_KNOB(CommRlwr, "plt_comm_rlwr", "$STR_FZA_AH64_COMM_RLWR", 0.015, 0.05);
