#pragma hemtt suppress pw3_padded_arg file

// The inner knob of a pair is listed first: the first within reach is the one used
CFG_KNOB(VideoIhadssBrt, "cpg_ihadss_brt", "$STR_FZA_AH64_VIDEO_IHADSS_BRT", 0.013, 0.05);
CFG_KNOB(VideoIhadssCon, "cpg_ihadss_con", "$STR_FZA_AH64_VIDEO_IHADSS_CON", 0.013, 0.05);
CFG_KNOB(VideoSymBrt, "cpg_sym_brt", "$STR_FZA_AH64_VIDEO_SYM_BRT", 0.013, 0.05);
// CFG_KNOB(VideoFlirLvl, "cpg_flir_lvl", "$STR_FZA_AH64_VIDEO_FLIR_LVL", 0.013, 0.05);
// CFG_KNOB(VideoFlirGain, "cpg_flir_gain", "$STR_FZA_AH64_VIDEO_FLIR_GAIN", 0.013, 0.05);
// CFG_LEVER(VideoAcm, "cpg_acm", "$STR_FZA_AH64_VIDEO_ACM", 0.013, 2, ARR_2(1, 0), ARR_2("$STR_FZA_AH64_LEVER_ON", "$STR_FZA_AH64_LEVER_OFF"));
CFG_KNOB(CommMaster, "cpg_comm_master", "$STR_FZA_AH64_COMM_MASTER", 0.015, 0.05);
CFG_KNOB(CommRlwr, "cpg_comm_rlwr", "$STR_FZA_AH64_COMM_RLWR", 0.015, 0.05);
