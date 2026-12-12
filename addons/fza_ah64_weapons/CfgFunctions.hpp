
// recompile = 1 UNCONDITIONALLY - required for -filePatching to work.
// This was gated behind `#ifdef __A3_DEBUG__`, which is DEAD CODE under HEMTT: that macro
// is hardcoded to 0 in a table the #ifdef existence check never consults, and cannot be
// defined (no project.toml key, no CLI flag). The #else branch always won, so every
// function was built compile-once-and-cache and patched .sqf files were never re-read.
// Costs nothing without -filePatching: no loose file exists, so it compiles the PBO copy
// once at mission start as before. See addons/bmkhs_helisim/cfgFunctions.hpp for the
// full write-up, and .hemtt/project.toml for the matching .sqfc exclude (both are needed).
#define R recompile = 1
class CfgFunctions
{
    class fza_ah64_weapons
    {
        tag = "fza_weapons";
        class functions {
            file = "\fza_ah64_weapons\functions";
            class edenPylonTurrets {R;};
            class init {R;};
            class jettisonAll {R;};
            class damageTargets {R;};
            class damageSend {R;};
            class damageApply {R;};
            class damageUnit {R;};
            class damageVehicle {R;};
        };
    };
    // The weapon action and fire functions keep the FZA tag they had in fza_ah64_controls
    class fza_ah64_weaponAction
    {
        tag = "FZA";
        class weapon {
            file = "\fza_ah64_weapons\functions\weapon";
            class wasHeld {R;};
            class wasHolder {R;};
            class wasSeat {R;};
            class wasState {R;};
            class wasUpdate {R;};
            class weaponActionSwitch {R;};
            class weaponAim {R;};
            class weaponAltLaunch {R;};
            class weaponFireCount {R;};
            class weaponFireExecute {R;};
            class weaponFireForward {R;};
            class weaponFireLease {R;};
            class weaponFireRate {R;};
            class weaponFireSend {R;};
            class weaponInhibit {R;};
            class weaponLog {R;};
            class weaponMissileAdvance {R;};
            class weaponMissileCycleType {R;};
            class weaponMissileCycleTypeSal {R;};
            class weaponMissileGetSelected {R;};
            class weaponMissileInventory {R;};
            class weaponMissilePriority {R;};
            class weaponPylonCheckValid {R;};
            class weaponRocketInventory {R;};
            class weaponRocketSetSelected {R;};
            class weaponShotParents {R;};
            class weaponSwapM230Mag {R;};
            class weaponTrajectoryChange {R;};
            class weaponTrigger {R;};
            class weaponTriggerAction {R;};
            class weaponTriggerAllowed {R;};
            class weaponTriggerUpdate {R;};
            class weaponTurretAim {R;};
            class weaponUpdateSelected {R;};
        };
    };
};
