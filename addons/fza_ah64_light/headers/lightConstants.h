// Lamps or strips the model has for each light, one shown at a time (model.cfg)
#define LIGHT_FLOOD_LEVELS 5
#define LIGHT_FORM_LEVELS  4
// Brightnesses of the lit panel legends, legends_1-5.rvmat
#define LIGHT_LEGEND_LEVELS 5

// Seconds; the left and right strobes flash in turn
#define LIGHT_STROBE_ON     0.07
#define LIGHT_STROBE_OFF    1.57
#define LIGHT_STROBE_PERIOD (LIGHT_STROBE_ON + LIGHT_STROBE_OFF)
// The strobes' beam, straight outboard so the cockpit stays dark: [outer angle, inner angle, fade]
#define LIGHT_STROBE_CONE        [170, 120, 1]
#define LIGHT_STROBE_INTENSITY   1400
#define LIGHT_STROBE_ATTENUATION [0, 0, 0, 1, 25, 40]
#define LIGHT_STROBE_RED   [1, 0.02, 0.01]
#define LIGHT_STROBE_WHITE [1, 0.95, 0.85]
#define LIGHT_LAMP_RANGE 10000
