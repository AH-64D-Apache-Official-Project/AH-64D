#include "\fza_ah64_mpd\headers\mpd_defines.hpp"

#define MFD_HANDLE_FUNCTION(var1, var2, var3, fnc) [ARR_3(var1, QUOTE(var2), QUOTE(var3))] call fnc

#define CFG_BUTTON_DOWN(className, Mempoint, Text, Distance, Code, Audio) \
class className {\
    positionType = "static";\
    position = Mempoint;\
    label = Text;\
    radius = Distance;\
    buttonDown = QUOTE(Code);\
    clickSound = Audio;\
}\

#define CFG_BUTTON_UP(className, Mempoint, Text, Distance, Code, Audio) \
class className {\
    positionType = "static";\
    position = Mempoint;\
    label = Text;\
    radius = Distance;\
    buttonUp = QUOTE(Code);\
    clickSound = Audio;\
}\

// A button that also runs code every frame while held, and when released
#define CFG_BUTTON_DOWN_HOLD_UP(className, Mempoint, Text, Distance, CodeDown, CodeHold, CodeUp, Audio) \
class className {\
    positionType = "static";\
    position = Mempoint;\
    label = Text;\
    radius = Distance;\
    buttonDown = QUOTE(CodeDown);\
    buttonHold = QUOTE(CodeHold);\
    buttonUp = QUOTE(CodeUp);\
    clickSound = Audio;\
}\

#define CFG_BUTTON_DOWN_CONDITIONS(className, Condition, Mempoint, Text, Distance, Code, Audio) \
class className {\
    condition = QUOTE(Condition);\
    positionType = "static";\
    position = Mempoint;\
    label = Text;\
    radius = Distance;\
    buttonDown = QUOTE(Code);\
    clickSound = Audio;\
}\

#define CFG_BUTTON_UP_CONDITIONS(className, Condition, Mempoint, Text, Distance, Code, Audio) \
class className {\
    condition = QUOTE(Condition);\
    positionType = "static";\
    position = Mempoint;\
    label = Text;\
    radius = Distance;\
    buttonUp = QUOTE(Code);\
    clickSound = Audio;\
}\


// A knob or lever of the model, named alike: its click point, its animation, whose phase is the setting, and its label
#define CFG_KNOB(className, Knob, Text, Distance, Step) \
class className {\
    positionType = "static";\
    position = Knob;\
    label = Text;\
    radius = Distance;\
    animation = Knob;\
    animLimits[] = {0, 1};\
    animSpeed = 0.005;\
    scrollIncrement = Step;\
    dragRange = 0.4;\
    dragStart = "playSound 'fza_ah64_button_rotary'";\
    dragging = "true";\
}\

#define CFG_LEVER(className, Lever, Text, Distance, Positions, States, StatesLabel) \
class className {\
    positionType = "static";\
    position = Lever;\
    label = Text;\
    radius = Distance;\
    animation = Lever;\
    animStates[] = {States};\
    animLabels[] = {StatesLabel};\
    animSpeed = 0.005;\
    buttonDown = __EVAL(format["[_this # 0, '%1', %2] call fza_fnc_animCycle", Lever, Positions]);\
    clickSound = "fza_ah64_switch_flip3";\
}\

#define CFG_SWITCH(className, Mempoint, Text, animationName, Distance, States, StatesLabel, Code, Code2, Audio) \
class className {\
    positionType = "anim";\
    position = Mempoint;\
    label = Text;\
    animation = animationName;\
    animStates[] = {States};\
    animLabels[] = {StatesLabel};\
    radius = Distance;\
    animend = QUOTE(Code);\
    buttonDown = QUOTE(Code2);\
    clickSound = Audio;\
}\
