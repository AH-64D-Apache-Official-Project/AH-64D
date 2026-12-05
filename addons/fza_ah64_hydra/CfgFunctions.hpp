// recompile = 1 UNCONDITIONALLY - required for -filePatching to work.
// This was gated behind `#ifdef __A3_DEBUG__`, which is DEAD CODE under HEMTT: that macro
// is hardcoded to 0 in a table the #ifdef existence check never consults, and cannot be
// defined (no project.toml key, no CLI flag). The #else branch always won, so every
// function was built compile-once-and-cache and patched .sqf files were never re-read.
// Costs nothing without -filePatching: no loose file exists, so it compiles the PBO copy
// once at mission start as before. See addons/bmkhs_helisim/cfgFunctions.hpp for the
// full write-up, and .hemtt/project.toml for the matching .sqfc exclude (both are needed).
#define RECOMPILE_FLAG recompile = 1
class CfgFunctions
{
    class fza_ah64_hydra {
        tag="fza_hydra";
        class functions {
            file = "\fza_ah64_hydra\functions";
            class aimSolve {RECOMPILE_FLAG;};
            class fired {RECOMPILE_FLAG;};
            class podLaunch {RECOMPILE_FLAG;};
            class payloadConfig {RECOMPILE_FLAG;};
            class payloadFired {RECOMPILE_FLAG;};
            class payloadReleased {RECOMPILE_FLAG;};
            class fuzeBurst {RECOMPILE_FLAG;};
            class patternNext {RECOMPILE_FLAG;};
            class fragQueue {RECOMPILE_FLAG;};
            class fragField {RECOMPILE_FLAG;};
            class fragDensity {RECOMPILE_FLAG;};
            class fragCover {RECOMPILE_FLAG;};
            class coverShare {RECOMPILE_FLAG;};
            class fragHits {RECOMPILE_FLAG;};
            class fragArmour {RECOMPILE_FLAG;};
            class fragUnit {RECOMPILE_FLAG;};
            class fragVehicle {RECOMPILE_FLAG;};
            class fragDebugBurst {RECOMPILE_FLAG;};
            class fragDebugUnit {RECOMPILE_FLAG;};
            class fragDebugDraw {RECOMPILE_FLAG;};
            class carArmoured {RECOMPILE_FLAG;};
            class impactDust {RECOMPILE_FLAG;};
            class dudPlace {RECOMPILE_FLAG;};
            class dudsToZeus {RECOMPILE_FLAG;};
        };
    };
};
