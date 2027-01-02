#pragma hemtt suppress pw3_padded_arg file

CFG_KNOB(Floodlighting, "plt_flood_knob", "$STR_FZA_AH64_INTR_LT_FLOOD", 0.025, 0.2);
CFG_KNOB(PrimaryLighting, "plt_primary_knob", "$STR_FZA_AH64_INTR_LT_PRIMARY", 0.025, 0.2);
CFG_KNOB(StandbyInstrumentLighting, "plt_stbyinst_knob", "$STR_FZA_AH64_INTR_LT_STBY_INST", 0.025, 0.2);
CFG_KNOB(FormationLights, "plt_extlt_form", "$STR_FZA_AH64_EXT_LT_FORM", 0.025, 0.25);
CFG_LEVER(NavLights, "plt_extlt_nav", "$STR_FZA_AH64_EXT_LT_NAV", 0.02, 3, ARR_3(1, 0.5, 0), ARR_3("$STR_FZA_AH64_LEVER_BRT", "$STR_FZA_AH64_LEVER_OFF", "$STR_FZA_AH64_LEVER_DIM"));
CFG_LEVER(AntiCollision, "plt_anticollision", "$STR_FZA_AH64_EXT_LT_ANTI_COL", 0.02, 3, ARR_3(1, 0.5, 0), ARR_3("$STR_FZA_AH64_LEVER_WHT", "$STR_FZA_AH64_LEVER_OFF", "$STR_FZA_AH64_LEVER_RED"));
