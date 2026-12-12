#define R recompile = 1

class CfgFunctions
{
    class fza_ah64_helisim_project
    {
        tag = "fza_ah64_helisim";
        class functions {
            file = "\fza_ah64_helisim\functions";
            class setup    {R;};
            class perFrame {R;};
            class rotorMatch {R;};
        };
        class custom {
            file = "\fza_ah64_helisim\functions\custom";
            class fuelCapacity  {R;};
            class perfData      {R;};
            class perfVariables {R;};
        };
    };
};
