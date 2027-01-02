#include "headers\lightConstants.h"

class CfgVehicles {
    class Helicopter;
    class Helicopter_Base_F: Helicopter {};
    class fza_ah64base : Helicopter_Base_F {
        #include "CfgAce.hpp"
    };
    class House;
    #include "CfgLamps.hpp"
};
