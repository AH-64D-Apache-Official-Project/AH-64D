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
    class fza_ah64_mpd {
        tag="fza_mpd";
        class functions {
            file = "\fza_ah64_mpd\functions";
            class acqDraw {RECOMPILE_FLAG;};
            class acqHandleControl {RECOMPILE_FLAG;};
            class bearingToScreen {RECOMPILE_FLAG;};
            class currentPage {RECOMPILE_FLAG;};
            class drawIcons {RECOMPILE_FLAG;};
            class execJs {RECOMPILE_FLAG;};
            class handleControl {RECOMPILE_FLAG;};
            class handleHold {RECOMPILE_FLAG;};
            class htmlCtrl {RECOMPILE_FLAG;};
            class htmlDefsJson {RECOMPILE_FLAG;};
            class htmlPoints {RECOMPILE_FLAG;};
            class htmlPreload {RECOMPILE_FLAG;};
            class htmlPush {RECOMPILE_FLAG;};
            class htmlReady {RECOMPILE_FLAG;};
            class htmlTexture {RECOMPILE_FLAG;};
            class iconBlink {RECOMPILE_FLAG;};
            class init {RECOMPILE_FLAG;};
            class propagatePage {RECOMPILE_FLAG;};
            class restoreValues {RECOMPILE_FLAG;};
            class setCurrentPage {RECOMPILE_FLAG;};
            class update {RECOMPILE_FLAG;};
        };
        class cursor {
            file = "\fza_ah64_mpd\functions\cursor";
            class cursorCompile {RECOMPILE_FLAG;};
            class cursorDisplaySelect {RECOMPILE_FLAG;};
            class cursorEnter {RECOMPILE_FLAG;};
            class cursorInArea {RECOMPILE_FLAG;};
            class cursorLabels {RECOMPILE_FLAG;};
            class cursorNearest {RECOMPILE_FLAG;};
            class cursorPick {RECOMPILE_FLAG;};
            class cursorPoint {RECOMPILE_FLAG;};
            class cursorToNts {RECOMPILE_FLAG;};
            class cursorUpdate {RECOMPILE_FLAG;};
        };
        class chan {
            file = "\fza_ah64_mpd\functions\chan";
            class chanShowFrequencies {RECOMPILE_FLAG;};
        };
        class fcr {
            file = "\fza_ah64_mpd\functions\fcr";
            class fcrCursorHover {RECOMPILE_FLAG;};
            class fcrRfhoData {RECOMPILE_FLAG;};
            class fcrRfhoDraw {RECOMPILE_FLAG;};
            class fcrRfhoHandleControl {RECOMPILE_FLAG;};
            class fcrTgtDraw {RECOMPILE_FLAG;};
            class fcrTgtHandleControl {RECOMPILE_FLAG;};
            class fcrTgtStore {RECOMPILE_FLAG;};
            class fcrZonesJson {RECOMPILE_FLAG;};
            class buildFCRIdent {RECOMPILE_FLAG;};
            class buildFCRTargetsJson {RECOMPILE_FLAG;};
            class fcrATMDraw {RECOMPILE_FLAG;};
            class fcrGTMDraw {RECOMPILE_FLAG;};
            class fcrRMAPDraw {RECOMPILE_FLAG;};
            class fcrStatusDraw {RECOMPILE_FLAG;};
            class fcrTPMDraw {RECOMPILE_FLAG;};
        };
        class fuel {
            file = "\fza_ah64_mpd\functions\fuel";
            class fuelGetData {RECOMPILE_FLAG;};
        };
        class tsd {
            file = "\fza_ah64_mpd\functions\tsd";
            class tsdFrame {RECOMPILE_FLAG;};
            class tsdPanDraw {RECOMPILE_FLAG;};
            class tsdPanHandleControl {RECOMPILE_FLAG;};
            class tsdPanHold {RECOMPILE_FLAG;};
            class tsdPanRoute {RECOMPILE_FLAG;};
            class tsdRptDraw {RECOMPILE_FLAG;};
            class tsdRptHandleControl {RECOMPILE_FLAG;};
            class tsdRptTargets {RECOMPILE_FLAG;};
            class tsdScale {RECOMPILE_FLAG;};
            class tsdScreenToWorld {RECOMPILE_FLAG;};
            class tsdWorldToScreen {RECOMPILE_FLAG;};
            class tsdRTEDraw {RECOMPILE_FLAG;};
            class tsdRTEHandleControl {RECOMPILE_FLAG;};
            class tsdRTMDraw {RECOMPILE_FLAG;};
            class tsdRTMHandleControl {RECOMPILE_FLAG;};
            class tsdScaleDraw {RECOMPILE_FLAG;};
            class tsdScaleHandleControl {RECOMPILE_FLAG;};
            class tsdSHOWDraw {RECOMPILE_FLAG;};
            class tsdSHOWHandleControl {RECOMPILE_FLAG;};
            class tsdTHRTDraw {RECOMPILE_FLAG;};
            class tsdTHRTHandleControl {RECOMPILE_FLAG;};
            class tsdWPTDraw {RECOMPILE_FLAG;};
            class tsdWPTEnterDetails {RECOMPILE_FLAG;};
            class tsdWPTHandleControl {RECOMPILE_FLAG;};
            class tsdWaypointStatusText {RECOMPILE_FLAG;};
            class wptBearingText {RECOMPILE_FLAG;};
            class tsdZNAccept {RECOMPILE_FLAG;};
            class tsdZNApply {RECOMPILE_FLAG;};
            class tsdZNCursorEnter {RECOMPILE_FLAG;};
            class tsdZNDraw {RECOMPILE_FLAG;};
            class tsdZNHandleControl {RECOMPILE_FLAG;};
            class tsdZNNeed {RECOMPILE_FLAG;};
            class tsdZNQuad {RECOMPILE_FLAG;};
            class tsdHtmlDraw {RECOMPILE_FLAG;};
            class tsdSegments {RECOMPILE_FLAG;};
            class tsdZoneDraft {RECOMPILE_FLAG;};
            class tsdZoneItems {RECOMPILE_FLAG;};
            class tsdZoneLabels {RECOMPILE_FLAG;};
        };
        class page {
            file = "\fza_ah64_mpd\functions\page";
            class pageABRDraw {RECOMPILE_FLAG;};
            class pageABRHandleControl {RECOMPILE_FLAG;};
            class pageACUtilDraw {RECOMPILE_FLAG;};
            class pageACUtilHandleControl {RECOMPILE_FLAG;};
            class pageASEDraw {RECOMPILE_FLAG;};
            class pageASEHandleControl {RECOMPILE_FLAG;};
            class pageASEHtmlDraw {RECOMPILE_FLAG;};
            class pageCHANDraw {RECOMPILE_FLAG;};
            class pageCHANHandleControl {RECOMPILE_FLAG;};
            class pageCODEDraw {RECOMPILE_FLAG;};
            class pageCODEHandleControl {RECOMPILE_FLAG;};
            class pageCOMDraw {RECOMPILE_FLAG;};
            class pageCOMHandleControl {RECOMPILE_FLAG;};
            class pageCOORDDraw {RECOMPILE_FLAG;};
            class pageCOORDHandleControl {RECOMPILE_FLAG;};
            class pageDMSDraw {RECOMPILE_FLAG;};
            class pageDMSHandleControl {RECOMPILE_FLAG;};
            class pageDTUDraw {RECOMPILE_FLAG;};
            class pageDTUHandleControl {RECOMPILE_FLAG;};
            class pageENGDraw {RECOMPILE_FLAG;};
            class pageENGProcedure {RECOMPILE_FLAG;};
            class pageENGHandleControl {RECOMPILE_FLAG;};
            class pageFCRDraw {RECOMPILE_FLAG;};
            class pageFCRHandleControl {RECOMPILE_FLAG;};
            class pageFCRRMAPHandleControl {RECOMPILE_FLAG;};
            class pageFCRTPMHandleControl {RECOMPILE_FLAG;};
            class pageFLTDraw {RECOMPILE_FLAG;};
            class pageFLTHandleControl {RECOMPILE_FLAG;};
            class pageFREQDraw {RECOMPILE_FLAG;};
            class pageFREQHandleControl {RECOMPILE_FLAG;};
            class pageFUELDraw {RECOMPILE_FLAG;};
            class pageFUELHandleControl {RECOMPILE_FLAG;};
            class pageMENUHandleControl {RECOMPILE_FLAG;};
            class pageMinigamesDraw {RECOMPILE_FLAG;};
            class pageMinigamesHandleControl {RECOMPILE_FLAG;};
            class pageMSGDraw {RECOMPILE_FLAG;};
            class pageMSGHandleControl {RECOMPILE_FLAG;};
            class pageNETDraw {RECOMPILE_FLAG;};
            class pageNETHandleControl {RECOMPILE_FLAG;};
            class pageTSDDraw {RECOMPILE_FLAG;};
            class pageTSDHandleControl {RECOMPILE_FLAG;};
            class pageVERDraw {RECOMPILE_FLAG;};
            class pageVERHandleControl {RECOMPILE_FLAG;};
            class pageVIDDraw {RECOMPILE_FLAG;};
            class pageVIDHandleControl {RECOMPILE_FLAG;};
            class pageWCADraw {RECOMPILE_FLAG;};
            class pageWCAHandleControl {RECOMPILE_FLAG;};
            class pageWPNDraw {RECOMPILE_FLAG;};
            class pageWPNHandleControl {RECOMPILE_FLAG;};
            class pagePERFDraw {RECOMPILE_FLAG;};
            class pagePERFHandleControl {RECOMPILE_FLAG;};
        };
        class rfi {
            file = "\fza_ah64_mpd\functions\rfi";
            class rfiIdent {RECOMPILE_FLAG;};
            class rfiMergedIdent {RECOMPILE_FLAG;};
            class rfiPoints {RECOMPILE_FLAG;};
            class rfiSymbol {RECOMPILE_FLAG;};
            class rfiSymbolPoints {RECOMPILE_FLAG;};
            class fcrRfiJson {RECOMPILE_FLAG;};
        };
        class ui {
            file = "\fza_ah64_mpd\functions\ui";
            class uiInit {RECOMPILE_FLAG;};
            class uiDrawPoint {RECOMPILE_FLAG;};
            class threatSymbolTune {RECOMPILE_FLAG;};
            class ghostIdent {RECOMPILE_FLAG;};
        };
        class video {
            file = "\fza_ah64_mpd\functions\video";
            class videoApply {RECOMPILE_FLAG;};
            class videoFcr {RECOMPILE_FLAG;};
            class videoLinesDraw {RECOMPILE_FLAG;};
            class videoSource {RECOMPILE_FLAG;};
            class videoState {RECOMPILE_FLAG;};
            class videoSymbols {RECOMPILE_FLAG;};
            class videoSymbolsShow {RECOMPILE_FLAG;};
        };
        class view {
            file = "\fza_ah64_mpd\functions\view";
            class viewHtmlLook {RECOMPILE_FLAG;};
            class viewSettings {RECOMPILE_FLAG;};
            class viewState {RECOMPILE_FLAG;};
        };
        class wpn {
            file = "\fza_ah64_mpd\functions\wpn";
            class wpnGunDraw {RECOMPILE_FLAG;};
            class wpnGunHandlecontrol {RECOMPILE_FLAG;};
            class wpnRktDraw {RECOMPILE_FLAG;};
            class wpnRktHandlecontrol {RECOMPILE_FLAG;};
            class wpnQuantityDraw {RECOMPILE_FLAG;};
            class wpnQuantityHandleControl {RECOMPILE_FLAG;};
            class wpnMslDraw {RECOMPILE_FLAG;};
            class wpnMslHandlecontrol {RECOMPILE_FLAG;};
            class wpnTrajDraw {RECOMPILE_FLAG;};
            class wpnTrajHandleControl {RECOMPILE_FLAG;};
        };
    };
};
