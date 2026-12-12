//Must match the hide values of blade1_blur_rpm and blade1_still_rpm in the model config
#define ROTOR_BLUR_RPM     0.4
#define ROTOR_BLUR_HYST    0.02

//A new speed is sent when Nr has moved by this fraction of itself, held between the two limits
#define ROTOR_RPM_STEP_REL 0.05
#define ROTOR_RPM_STEP_MIN 0.002
#define ROTOR_RPM_STEP_MAX 0.02

#define ROTOR_PHASE_TARGET 100000
#define ROTOR_PHASE_WRAP   4000
