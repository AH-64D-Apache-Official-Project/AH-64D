#ifndef FZA_AH64_CONTROLS_HEADERS_SYSTEM_CONSTANTS_H
#define FZA_AH64_CONTROLS_HEADERS_SYSTEM_CONSTANTS_H

#define SIGHT_HMD  0
#define SIGHT_TADS 1
#define SIGHT_FCR  2

#define FCR_MODE_OFF           0
#define FCR_MODE_ON_SINGLE     1
#define FCR_MODE_ON_CONTINUOUS 2
#define FCR_MODE_FAULT     3

// Range sources, per crew station (fza_fnc_targetingRange)
#define RANGE_SRC_DEFAULT 0
#define RANGE_SRC_LASER   1
#define RANGE_SRC_RADAR   2
#define RANGE_SRC_NAV     3
#define RANGE_SRC_MANUAL  4
#define RANGE_SRC_AUTO    5

// The crew station with FCR as its sight, the last to select it, or the CPG linked with TADS as its sight: "plt", "cpg" or
// "" for none. Only it scans, slews and slaves the FCR.
#define FCR_OWNER(heli) ((heli) getVariable ["fza_ah64_fcrOwner", ""])

// The CPG's sight select LINK: with TADS the FCR centerline follows the TADS LOS (TADS-L), with FCR the slave switch
// slaves the TADS to the NTS (FCR-L). Off on any sight selection, a second press, or the FCR taken by the pilot.
#define CPG_LINK(heli) ((heli) getVariable ["fza_ah64_cpgLink", false])

// NVS MODE switch per crew station, fza_ah64_nvsMode_plt / _cpg (fza_ihadss_fnc_nvsState)
#define NVS_MODE_OFF   0
#define NVS_MODE_NORM  0.5
#define NVS_MODE_FIXED 1
// The pilot's VIDEO panel and the CPG's equivalent, per crew station (fza_ihadss_fnc_videoPanel): knobs 0-1, ACM 0/1.
// Where they start is their animation sources' initPhase
#define VIDEO_PANEL_IHADSS_BRT 0
#define VIDEO_PANEL_IHADSS_CON 1
#define VIDEO_PANEL_SYM_BRT    2
#define VIDEO_PANEL_FLIR_LVL   3
#define VIDEO_PANEL_FLIR_GAIN  4
#define VIDEO_PANEL_ACM        5
// HDU picture opacity at full IHADSS CON
#define HDU_PICTURE_ALPHA_MAX  0.9
// The CPG's LST mode switch
#define LST_MODE_OFF  0
#define LST_MODE_AUTO 1
#define LST_MODE_MAN  2
// A script camera's FOV goes no narrower (camSetFov): the TADS pictures, script cameras (fza_ihadss_fnc_tadsCamera), show
// a narrower FOV at this, and are placed into at this
#define TADS_CAMERA_MIN_FOV 0.01
// How much wider the FLIR's picture is rendered and larger it is drawn, which lowers its resolution: 1, and 2 in zoom
// (optics modes 3 and 7), the narrow field of view's picture enlarged. Always 1 for the DTV and DVO (8 on)
#define TADS_FLIR_SCALE(mode) ([[1, 2] select (mode in [3, 7]), 1] select (mode > 7))
// The TADS aim point sent by the machine turning it (fza_ihadss_fnc_tadsLosSend): at most 30 times a second, once the line
// of sight to it has moved this far (about radians), sent again this often (s), and not used once this old (s)
#define TADS_LOS_SEND_PERIOD (1 / 30)
#define TADS_LOS_SEND_MIN 2e-5
#define TADS_LOS_KEEPALIVE 1
#define TADS_LOS_STALE 3
// The aim point's range: at least, as far as objects are checked for, and at most (m)
#define TADS_AIM_MIN 100
#define TADS_AIM_OBJECTS 5000
#define TADS_AIM_MAX 15000
// How much of its way to its command the game turns the TADS turret, per second (measured at 14 to 60 fps)
#define TADS_TURRET_GAIN 4
// The TADS kept steady (fza_ihadss_fnc_tadsLosSteady): the window its turret's extra rate is taken over (s), how far the
// turret may be from where it would be and from its command (about radians), how near a gimbal stop counts as at it (deg),
// how long it then takes to settle (s), and how quickly the line of sight is eased onto the turret meanwhile (per second)
#define TADS_STEADY_WINDOW 0.5
#define TADS_STEADY_OFF 0.05
#define TADS_STEADY_STOP 0.5
#define TADS_STEADY_SETTLE 0.3
#define TADS_STEADY_EASE 10
// Heads down, how far the sight may be from the turret to be taken as the TADS (deg)
#define TADS_SIGHT_OFF 3
// The CPG's image auto tracker, fza_ah64_iat (fza_ihadss_fnc_iatUpdate), and its polarity switch
#define IAT_OFF   0
#define IAT_TRACK 1
#define IAT_COAST 2
#define IAT_STOP  3
#define IAT_FAIL  4
#define IAT_SIZING 5
#define IAT_IDLE  [IAT_OFF, 0, objNull, [], [], [0, 0, 0], -1, [0, 0], -1, [], false]
#define IAT_POL_WHITE 0
#define IAT_POL_AUTO  1
#define IAT_POL_BLACK 2
// Sizes are fractions of the field of view's half width: a target is searched for within IAT_SEARCH of the reticle,
// needs a half size from IAT_MIN_SIZE to IAT_GATE_MAX, which the gates grow to (half the field of view across)
#define IAT_SEARCH     0.1
#define IAT_MIN_SIZE   0.0075
#define IAT_GATE_MAX   0.5
#define IAT_RANGE      8000
#define IAT_VISIBLE    0.3
// With the polarity switch against how the target shows, how much bigger it must be and how much of it visible
#define IAT_MISMATCH_SIZE    2
#define IAT_MISMATCH_VISIBLE 0.6
// Check rate, time to reacquire before stop mode, time an FOV change loses the target; IAT held this long starts sizing
// the gates, growing over IAT_SIZE_TIME and shrinking back (s)
#define IAT_CHECK_EVERY 0.1
#define IAT_REACQUIRE   2
#define IAT_FOV_SETTLE  0.5
#define IAT_HOLD        0.6
#define IAT_SIZE_TIME   4.5
// On capture the gates take this long to fit the target (s)
#define IAT_GATE_TIME   1
// How far ahead of a target the TADS is commanded (s): against the aircraft's own motion, as long as the turret trails its
// command, and with the target's, as it trails a point that moves in the world by a little more
#define IAT_LEAD        (1 / TADS_TURRET_GAIN)
#define IAT_LEAD_TARGET 0.3
// NVS MODE FIXED: fixed forward, the aircraft centerline 4.9 deg below the airframe datum
#define NVS_FIXED_EL -4.9
// The TADS as an NVS sensor slews noticeably slower in azimuth than the PNVS, deg/s
#define TADS_NVS_SLEW_RATE 60
// The PNVS turret's slew rate, deg/s
#define PNVS_SLEW_RATE 120
// Correction added to the night vision sensor a crew station drives in NVS MODE NORM, by its azimuth
// [az, az bias, el bias], so its picture lines up with the world from where its head is; measured in game
// (fza_ihadss_fnc_nvsBias). The pilot's is on top of the PNVS turret's own (fza_ihadss_fnc_pnvsControl); the CPG's
// with the controls is for its head moving with the aircraft
#define NVS_BIAS_PLT        [[-90, 0, -0.4], [-67.5, 0, -0.3], [-45, 0, 0.1], [-22.5, 0, -0.4], [0, 0, -0.25], [22.5, 0, -0.4], [45, 0, 0.1], [67.5, 0, -0.25], [90, 0, -0.45]]
#define NVS_BIAS_CPG        [[-90, 0, 0.1], [-67.5, 0, -1.79], [-45, 0, -3.35], [-22.5, 0, -4.37], [0, 0, -4.7], [22.5, 0, -4.37], [45, 0, -3.35], [67.5, 0, -1.79], [90, 0, 0.1]]
#define NVS_BIAS_CPG_FLYING [[-90, -1.55, -2.85], [-45, -1.4, -2.9], [0, -1.55, -1.28], [45, -1.3, 1.03], [90, -1.25, 2.74]]
// A TADS turned as an NVS sensor that its crewmember has not reported for this long (s) is set back by the other
#define TADS_NVS_REPORT_TIMEOUT 2

// Missile drag (BIKI CfgAmmo airFriction): a = 0.002 x airFriction x speed squared, which the Hellfire TOF estimate
// matches in game within half a second
#define MISSILE_DRAG_SCALE 0.002
// Hellfire TOF (fza_hellfire_fnc_tofEstimate): approximate climb above the launch for the LO and HI trajectories, m
#define HELLFIRE_CLIMB_LO 100
#define HELLFIRE_CLIMB_HI 300
// Scripted warhead wounds each machine applies in a frame
#define DAMAGE_WOUNDS_PER_FRAME 18
// Rockets (fza_hydra_fnc_aimSolve): where they leave the pods, in model space, which the pylon solution is measured from:
// the tubes' centre is 0.33 m below the pylon pivot axis (osa_pylon) and 0.02 m ahead of it
#define HYDRA_LAUNCH_POS(heli) (((heli) selectionPosition ["osa_pylon", "Memory"]) vectorAdd [0, 0.02, -0.33])
// The rocket's flight as recorded in game: it leaves the pod at rest along the pod line and its body
// keeps that direction; the motor gives 0.86 of the config thrust; drag is 0.00192 x airFriction x the speed along the
// body squared, and side friction sideAirFriction x the speed across it squared (none in the rockets' config). These
// reproduce the recorded speeds within 2 m/s and, with sideAirFriction 0.004, the velocity's angle off the body within
// 0.05 deg over 17 s of flight.
#define HYDRA_INIT_SPEED   0
#define HYDRA_THRUST_SCALE 0.86
#define HYDRA_DRAG_SCALE   0.00192
#define HYDRA_SIDE_SCALE   1
// Pylon articulation (PYLON LIMIT): +4 to -15 deg in the air, +4 to -5 deg on the ground
#define HYDRA_PYLON_MIN_AIR    -15
#define HYDRA_PYLON_MIN_GROUND -5
#define HYDRA_PYLON_MAX        4
// ACCEL LIMIT: below this vertical load factor the rotor may obstruct the rockets
#define HYDRA_ACCEL_LIMIT_G 0.5
// Rocket payloads: how old a solution a fuze can be set from, and how far ahead of the solution the rocket flies (s)
#define HYDRA_FUZE_AGE  0.5
#define HYDRA_FUZE_LEAD 0.03
// How far back and forward along its path a rocket is moved to burst at its distance (m)
#define HYDRA_FUZE_BACK    150
#define HYDRA_FUZE_FORWARD 40
// Bursts sent together (s, m), people worked out a frame, bursts traced to each, hits at most
#define HYDRA_FRAG_BATCH_TIME 0.25
#define HYDRA_FRAG_BATCH_DIST 250
#define HYDRA_FRAG_PER_FRAME  24
#define HYDRA_FRAG_EMITTERS   3
#define HYDRA_FRAG_MAX_HITS   10
// The share of fragments cover lets through, by the first of these in its penetration material; nothing else lets any
#define HYDRA_FRAG_COVER [["foliage", 0.8], ["cloth", 0.8], ["void", 1], ["\metal.", 0.5], ["glass.", 0.25], ["glass_plate", 0.25], \
    ["plastic", 0.25], ["wood_plate", 0.25], ["metal_plate_thin", 0.25], ["hay", 0.25], ["leather", 0.25]]
// How far a fragment falls over a distance (m), from its release speed (m/s) and drag (its -airFriction): slowed as the
// engine slows a bullet, its fall slowed by the same drag
#define HYDRA_FRAG_DROP(dist,speed,drag) (4.9033 / ((((drag) max 1e-4) * (speed)) ^ 2) * ((exp (2 * ((drag) max 1e-4) * (dist)) - 1) / 2 - ((drag) max 1e-4) * (dist)))
// The share of their reach before fragments thin out with it, and the outline they can hit (m2)
#define HYDRA_FRAG_FULL       0.7
#define HYDRA_AREA_STANDING   0.7
#define HYDRA_AREA_CROUCHED   0.45
#define HYDRA_AREA_PRONE      0.25
// The same for a tyre and a window, half hidden by the vehicle, and the armor config value from which its glass holds
#define HYDRA_AREA_TYRE        0.15
#define HYDRA_AREA_GLASS       0.25
#define HYDRA_VEHICLE_ARMOURED 100
// ACE medical's armour for a bare head or body
#define HYDRA_ARMOUR_SKIN     2
// Duds: their share of the submunitions, scatter (m), the wait after the last one goes off (s)
#define HYDRA_DUD_CHANCE      0.1
#define HYDRA_DUD_MINE        "BombCluster_01_UXO1_F"
#define HYDRA_DUD_SCATTER     5
#define HYDRA_DUD_DELAY       5
// Testing only (fza_hydra_fragDebug): how long a burst is shown (s), paths worked out a frame, how often a real
// fragment's position is recorded (s) and for how long (s), how far round the burst they are looked for (m)
#define HYDRA_DEBUG_LIFE       60
#define HYDRA_DEBUG_RAYS       300
#define HYDRA_DEBUG_DART_STEP  0.05
#define HYDRA_DEBUG_DART_TIME  10
#define HYDRA_DEBUG_DART_RANGE 200

// A coordinate point as the acquisition source is its name, W01, C51 or T01; ?01 when no point is stored
#define ACQ_POINT_NONE "?01"
#define ACQ_IS_POINT(acq) ((acq) regexMatch "^[WCT?][0-9]{2}$")

#define RANGE_DEFAULT_PLT     1500
#define RANGE_DEFAULT_CPG     3000
#define RANGE_MANUAL_MIN      100
#define RANGE_MANUAL_MAX      50000
#define RANGE_AUTO_MAX        50000
#define RANGE_NAV_MAX         32000
#define RANGE_LASER_MIN       500
#define RANGE_LASER_MAX       9999

#define WAS_WEAPON_NONE 0
#define WAS_WEAPON_GUN  1
#define WAS_WEAPON_RKT  2
#define WAS_WEAPON_MSL  3

//FCR
#define FCR_LIMIT_MIN_RANGE              500  //For FCR/TSD display presentation only!
#define FCR_LIMIT_FORCE_LOBL_RANGE       2000
#define FCR_DISPLAY_LOAL_LOBL_RANGE      1500 //FCR/TSD symbols: stationary targets LOBL at or inside, LOAL beyond; nothing to do with the missile
#define ARH_LOAL_LOBL_SWITCH_RANGE       2500 //Hellfire RF: LOBL/LOAL engagement switch range; nothing to do with the FCR symbols
#define ARH_MOVER_DATA_MAX_AGE           5    //Hellfire RF: a moving FCR target is led from its scanned position for at most this long (s)
#define FCR_LIMIT_STATIONARY_RANGE       6000 //For FCR/TSD display presentation only!
#define FCR_LIMIT_MOVING_RANGE           8000 //For FCR/TSD display presentation only!
#define FCR_LIMIT_MOVING_MIN_SPEED_KMH   6
#define FCR_SCAN_RATE_DEGS               60 //antenna azimuth rate — constant across modes, smaller sectors scan faster
#define FCR_TPM_SCAN_RATE_DEGS           120 //TPM antenna rate — faster than targeting modes for rapid terrain refresh
#define FCR_TPM_ANTENNA_EL               [-0.5, -3] //TPM antenna elevation, ELEV FAR / NEAR
#define FCR_TPM_BEAM_HALF_EL             5.5 //Assumed: terrain further below the antenna elevation than this is not measured
#define FCR_BURST_SCANS                  [2, 2, 3, 4] //Scans per scanburst W/M/N/Z (GTM/RMAP; ATM is 2): the looks a target gets
#define FCR_TARGET_FILE                  256  //Targets the radar tracks, in priority order: the TSD attack phase shows all with TOTAL TGTS/OBSTACLES
#define FCR_PAGE_NAV_PHASE_DISPLAY_TARGETS 16 //The top targets the FCR formats, the IHADSS and the TSD nav phase show, and the NTS cycles through
// Added to a target's priority rank (fza_fcr_fnc_update): taken off in the active PF zone, added in an active NF zone
#define FCR_ZONE_PRIORITY 100000
//--Scanburst result W/M/N/Z: at the end of each scanburst (FCR_BURST_SCANS cycles, a single scan's length, and each
//  burst-length stretch of a continuous scan) a target is bright, dim, or not shown (the rest) by these chances
#define FCR_STATIONARY_BRIGHT            [0.30, 0.40, 0.50, 0.60]
#define FCR_STATIONARY_DIM               [0.40, 0.35, 0.30, 0.25]
#define FCR_MOVING_BRIGHT                [0.80, 0.85, 0.90, 0.95] //Doppler separates movers from the clutter
#define FCR_MOVING_DIM                   [0.15, 0.11, 0.07, 0.03]
#define FCR_STATIONARY_MEMORY            3    //Scan-to-scan correlation: a stationary target shows its best of this many scanbursts; a mover its latest
//--Clutter (false returns, GTM/RMAP): clutter discretes the radar holds in the scanned sector, uncorrelated: each
//  scanburst shows each afresh by these chances, not shown 0.55
#define FCR_CLUTTER_POOL                 5    //About 2-3 clutter symbols at a time in any scan size
#define FCR_CLUTTER_SEARCH               60   //Random points looked at per update to fill the pool, at most
#define FCR_CLUTTER_BRIGHT               [0.20, 0.25, 0.30, 0.35]
#define FCR_CLUTTER_DIM                  [0.25, 0.20, 0.15, 0.10]

//--TPM obstacle derivation (towers/vertical items + RCS + minimum height)
#define FCR_OBST_TOWER_RATIO             1.5  //tower-like: height at least this x the widest footprint dimension
#define FCR_OBST_TOWER_MIN_HEIGHT_M      8    //tower-like structures qualify at this height (lamps, masts, pylons)
#define FCR_OBST_TALL_HEIGHT_M           13   //any shape this tall qualifies (control towers, hangars)

// RF missile power (WPN page MSL PWR): ALL, AUTO by the missiles available, NONE; a missile powered is aligned and ready
// after RF_BOOT_MIN to RF_BOOT_MAX seconds
#define MSL_PWR_ALL                      0
#define MSL_PWR_AUTO                     1
#define MSL_PWR_NONE                     2
#define RF_BOOT_MIN                      2
#define RF_BOOT_MAX                      3
// Missile MODE (WPN page R2), each crew station's: NORM selects the next missile of the type in firing order after each shot,
// MAN the crew station's missile advance selects it (fza_fnc_weaponMissileAdvance)
#define MSL_MODE_NORM                    "NORM"
#define MSL_MODE_MAN                     "MAN"
#define MSL_MODE_RIPL                    "RIPL" //Selectable; no ripple fire yet, it selects as NORM
#define MSL_MODES                        [MSL_MODE_NORM, MSL_MODE_MAN, MSL_MODE_RIPL] //The MODE pop-out's R1-R3
// Seconds the trigger is held before a missile is asked for (fza_fnc_weaponTriggerUpdate)
#define MSL_TRIGGER_HOLD                 1
// The missile positions (pylon slots 0-15) in the order they are fired
#define MSL_FIRING_ORDER                 [0, 12, 1, 13, 2, 14, 3, 15, 4, 8, 5, 9, 6, 10, 7, 11]
#define RF_STATE_UNPOWERED               0
#define RF_STATE_ALIGNING                1
#define RF_STATE_READY                   2

// TADS->RF handoff LOBL scan radius (metres around handoff position)
#define TADS_RF_LOBL_SCAN_RADIUS         3.5

// Shared ARH/RF chaff interaction tuning
#define RF_CM_CHECK_RADIUS               50
#define RF_CM_CHECK_INTERVAL_SEEKER      0.2
#define RF_CM_CHECK_INTERVAL_HANDOFF     0.25
#define RF_CM_PER_CHAFF_CHANCE           0.10
#define RF_REACQUIRE_DELAY               0.7

//--FCR Priority
#define FCR_TYPE_UNKNOWN    0
#define FCR_TYPE_FLYER      1
#define FCR_TYPE_HELICOPTER 2
#define FCR_TYPE_TRACKED    3
#define FCR_TYPE_WHEELED    4
#define FCR_TYPE_ADU        5

// FCR display mode
#define FCR_DISP_MODE_OFF   0
#define FCR_DISP_MODE_GTM   1
#define FCR_DISP_MODE_ATM   2
#define FCR_DISP_MODE_RMAP  3
#define FCR_DISP_MODE_TPM   4

#endif
