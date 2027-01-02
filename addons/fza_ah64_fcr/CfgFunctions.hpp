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
    class fza_ah64_fcr {
        tag="fza_fcr";
        class functions {
            file = "\fza_ah64_fcr\functions";
            class buildScanSnapshot {RECOMPILE_FLAG;};
            class antsIndex {RECOMPILE_FLAG;};
            class armScanStart {RECOMPILE_FLAG;};
            class controller {RECOMPILE_FLAG;};
            class cycleNTS {RECOMPILE_FLAG;};
            class init {RECOMPILE_FLAG;};
            class animateFCR {RECOMPILE_FLAG;};
            class mergeTargets {RECOMPILE_FLAG;};
            class resolveDisplay {RECOMPILE_FLAG;};
            class stateControl {RECOMPILE_FLAG;};
            class update {RECOMPILE_FLAG;};
            class buildTPMData {RECOMPILE_FLAG;};
            class applyScanSize {RECOMPILE_FLAG;};
            class getScanTiming {RECOMPILE_FLAG;};
            class setCenterline {RECOMPILE_FLAG;};
            class slaveCenterline {RECOMPILE_FLAG;};
            class slewCenterline {RECOMPILE_FLAG;};
            class releaseOwner {RECOMPILE_FLAG;};
            class stopScan {RECOMPILE_FLAG;};
            class radarSet {RECOMPILE_FLAG;};
            class displayUiInit {RECOMPILE_FLAG;};
            class setMode {RECOMPILE_FLAG;};
            class singleScan {RECOMPILE_FLAG;};
            class rfiCued {RECOMPILE_FLAG;};
            class rfiCuedExit {RECOMPILE_FLAG;};
            class updateTPMObstacles {RECOMPILE_FLAG;};
            class videoClear {RECOMPILE_FLAG;};
            class tpmSample {RECOMPILE_FLAG;};
            class rmapSample {RECOMPILE_FLAG;};
            class videoSync {RECOMPILE_FLAG;};
            class revealOffset {RECOMPILE_FLAG;};
            class targetShown {RECOMPILE_FLAG;};
            class usable {RECOMPILE_FLAG;};
        };
    };
};
