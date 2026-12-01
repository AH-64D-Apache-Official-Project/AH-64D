class CfgAmmo {
    class MissileBase;
    class GrenadeBase;
    class FlareCore;
    class BulletCore;
    class BulletBase: BulletCore
    {
        class HitEffects;
    };
    class B_9x21_Ball: BulletBase {};
    class ammo_Penetrator_Base;

    class fza_275_base: MissileBase 
    {
        airLock                     = 0;
        irLock                      = 0;
        laserLock                   = 0;
        maneuvrability              = 0;
        weaponLockSystem            = 0;
        simulation                  = "shotRocket";
        manualControl               = 0;
        maxControlRange             = 0;

        ace_caliber                 = 20;    // ACE rearm: supply points per rocket pod

        ace_frag_enabled            = 0;
        ace_frag_skip               = 1;

        fza_wpnPageIconB            = "";
        fza_wpnPageIconG            = "";
        fza_shortCode               = "";
        fza_weaponName              = "";

        soundfly[]                  = {"fza_ah64_controls\data\audio\Flyby\SoundFly1.ogg", 1, 1, 400};
        soundsetexplosion[]         = {"fza_rocket_explosion_soundset", "fza_soundset_hydra_explosion_stereo", "fza_shell_explosion_reverb_soundset"};
        soundsetsoniccrack[]        = {"fza_soundset_hydra_flyby"};
        model                       = "\fza_ah64_hydra\fza_hydra_m151_wep.p3d";
        explosionEffects            = "GrenadeExplosion";
        effectsmissile              = "fza_hydraEffect";
        effectsMissileInit          = "";
        muzzleEffect                = "";
        effectFly                   = "";

        hit                         = 30;
        indirectHit                 = 4;
        indirectHitRange            = 2;

        //AI uasge
        aiAmmoUsageFlags            = "128+512";
        allowAgainstInfantry        = 1;
        cost                        = 75;
        aiRateOfFire                = 0.3;
        aiRateOfFireDistance        = 0;

        weaponType                  = "rocket";
        suppressionRadiusHit        = 15;
        dangerRadiusHit             = 40;
        initTime                    = 0.02;
        maxSpeed                    = 840;
        thrustTime                  = 0.5;
        thrust                      = 1700;
        fuseDistance                = 75;
        airFriction                 = 0.05;
        // None: the rocket's body keeps its launch direction, so side friction only pulls the velocity back up onto it,
        // a lift the real rocket lacks. Without it the pylons reach their +4 deg limit at about 4.5 km from a level hover,
        // and 7.5 km takes about 5 deg of nose up on top, as flown
        sideAirFriction             = 0;
        timeToLive                  = 17;
        whistleDist                 = 24;

        class CamShakeExplode
        {
            power = 16;
            duration = 1.8;
            frequency = 20;
        };
        class CamShakeHit
        {
            power = 80;
            duration = 0.6;
            frequency = 20;
        };
    };
    class fza_275_m151: fza_275_base
    {
        ace_frag_enabled            = 1;
        ace_frag_skip               = 0;
        fza_shortCode               = "6PD";
        fza_weaponName              = "fza_275_m151_wep";
        model                       = "\fza_ah64_hydra\fza_hydra_m151_wep.p3d";
        proxyShape                  = "\fza_ah64_hydra\fza_hydra_m151.p3d";
        hit                         = 60;
        indirectHit                 = 40;
        indirectHitRange            = 13;
        suppressionRadiusHit        = 20;
    };
    // Bursting one (fza_hydra_fnc_fuzeBurst) also sets off its own explosion, so it has none
    class fza_275_payload_base: fza_275_base
    {
        explosionEffects            = "";
        CraterEffects               = "";
        explosionSoundEffect        = "";
        soundsetexplosion[]         = {};
        soundHit1[]                 = {"A3\sounds_f\dummysound.wss",2.5118864,1,5};
        multiSoundHit[]             = {"soundHit1",1};
        indirectHit                 = 0;
        indirectHitRange            = 0;

        class CamShakeExplode
        {
            power = 0;
            duration = 0;
            frequency = 0;
        };
    };
    class fza_275_m255a1: fza_275_payload_base
    {
        fza_shortCode               = "6FL";
        fza_weaponName              = "fza_275_m255a1_wep";
        model                       = "\fza_ah64_hydra\fza_hydra_m261_wep.p3d";
        proxyShape                  = "\fza_ah64_hydra\fza_hydra_m261.p3d";

        submunitionDirectionType    ="SubmunitionModelDirection";
        submunitionAmmo             = "fza_flec_cluster";
        submunitionConeType[]       = {"randomcenter",30};
        submunitionConeAngle        = 3;
        // Any more bursts it at the pod from a hover: it falls before its motor fires, towards the ground below
        triggerDistance             = 0;
        submunitionInitSpeed        = 500;
        deleteParentWhenTriggered   = 1;
        submunitionInitialOffset[]  = {0,0,2};

        // Fuze set from the range source (fza_hydra_fnc_payloadConfig), metres
        fza_fuzeShort               = 400;
        fza_fuzeMinRange            = 800;
        fza_fuzeMaxRange            = 7500;
        // The flechettes not seen, with the 30 above 1179
        fza_fragCount               = 1149;
        fza_fragCone                = 3;
        fza_fragReach               = 600;
        // Before body armour, twice the hit of a .50 round. Bare skin on the head and body counts as 2
        fza_fragDamage              = 60;
        fza_fragArmour              = 1;
        // Full damage up to the first range, falling to this share of it at the second (m)
        fza_fragFalloff[]           = {3000, 7000, 0.6};
        fza_fragType                = "bullet";

        //AI uasge
        aiAmmoUsageFlags            = "64+128";
        cost                        = 100;
    };
    class fza_275_m257: fza_275_base 
    {
        fza_shortCode               = "6IL";
        fza_weaponName              = "fza_275_m257_wep";
        model                       = "\fza_ah64_hydra\fza_hydra_m261_wep.p3d";
        proxyShape                  = "\fza_ah64_hydra\fza_hydra_m261.p3d";
        CraterEffects               = "ATMissileCrater";

        submunitionAmmo             = "fza_m257_flare";
        submunitionCount            = 1;
        submunitionConeAngle        = 0;
        deleteParentWhenTriggered   = 1;

        triggerTime                 = 5.6;
        soundHit1[]                 = {"A3\sounds_f\dummysound.wss",2.5118864,1,5};
        multiSoundHit[]             = {"soundHit1",1};

        //AI uasge
        aiAmmoUsageFlags            = "1";
        allowAgainstInfantry        = 0;
    };
    class fza_275_m261: fza_275_payload_base
    {
        fza_shortCode               = "6MP";
        fza_weaponName              = "fza_275_m261_wep";
        model                       = "\fza_ah64_hydra\fza_hydra_m261_wep.p3d";
        proxyShape                  = "\fza_ah64_hydra\fza_hydra_m261.p3d";

        submunitionDirectionType    = "SubmunitionModelDirection";
        submunitionAmmo             = "fza_m73mpsm";
        submunitionConeType[]       = {"randomcenter",9};
        // 0 scatters them up to 43 deg
        submunitionConeAngle        = 0.001;
        // As fza_275_m255a1
        triggerDistance             = 0;
        // Released at the rocket's speed; fza_pattern spreads them
        submunitionInitSpeed        = 0;
        submunitionParentSpeedCoef  = 1;
        deleteParentWhenTriggered   = 1;

        // Fuze set from the range source: bursts short of and above the target for the submunitions to fall onto it (m, s)
        fza_fuzeShort               = 150;
        fza_fuzeHeight              = 50;
        fza_fuzeFall                = 4.4;
        fza_fuzeMinRange            = 500;
        fza_fuzeMaxRange            = 7000;
        // Range, length along it and width, metres
        fza_pattern[]               = {{1000,56,17},{2000,44,16},{3000,38,16},{4000,30,14},{5000,22,13}};

        //AI uasge
        aiAmmoUsageFlags            = "64+128";
        cost                        = 100;
    };
    class fza_275_m278: fza_275_base 
    {
        fza_shortCode               = "6IR";
        fza_weaponName              = "fza_275_m278_wep";
        model                       = "\fza_ah64_hydra\fza_hydra_m261_wep.p3d";
        proxyShape                  = "\fza_ah64_hydra\fza_hydra_m261.p3d";
        CraterEffects               = "ATMissileCrater";

        submunitionAmmo             = "fza_m278_flare";
        submunitionCount            = 1;
        submunitionConeAngle        = 0;
        deleteParentWhenTriggered   = 1;

        triggerTime                 = 5.4;
        soundHit1[]                 = {"A3\sounds_f\dummysound.wss",2.5118864,1,5};
        multiSoundHit[]             = {"soundHit1",1};

        //AI uasge
        aiAmmoUsageFlags            = "1";
        allowAgainstInfantry        = 0;
    };
    
    ///////////////////////////////////////////////////////////////////////
    //////////////////////////////SUBMUNITIONS/////////////////////////////
    ///////////////////////////////////////////////////////////////////////
    
    class fza_penetrator_m73: ammo_Penetrator_Base
    {
        caliber                     = 7;
        hit                         = 85;
    };
    class fza_m73mpsm: GrenadeBase
    {
        // Scripted fragments instead
        ace_frag_enabled            = 0;
        ace_frag_skip               = 1;
        // Each radius where 90% of prone people in the open are hit (m), and its chance: landing upright or tilted
        fza_fragRadii[]             = {20, 0.66, 5, 0.33};
        // Before body armour, as fza_275_m255a1
        fza_fragDamage              = 2;
        fza_fragArmour              = 1;
        fza_fragType                = "grenade";

        // Shaped charge
        submunitionAmmo             = "fza_penetrator_m73";
        submunitionDirectionType    = "SubmunitionModelDirection";
        submunitionInitSpeed        = 1000;
        submunitionParentSpeedCoef  = 0;
        submunitionInitialOffset[]  = {0,0,-0.2};
        triggerOnImpact             = 1;
        deleteParentWhenTriggered   = 0;

        soundsetexplosion[]         = {"fza_soundset_hydra_explosion_small", "fza_soundset_hydra_explosion", "fza_soundset_hydra_explosion_reverb"};
        simulation                  = "shotShell";
        model                       = "\A3\weapons_f\ammo\UGL_slug"; //M73 model needed.
        explosionEffects            = "ExploAmmoExplosion";
        CraterEffects               = "ExploAmmoCrater";
        muzzleEffect                = "";
        hit                         = 30;
        indirectHit                 = 10;
        indirectHitRange            = 3;
        visibleFire                 = 1;
        audibleFire                 = 30;
        visibleFireTime             = 3;
        dangerRadiusHit             = 60;
        suppressionRadiusHit        = 30;
        explosive                   = 1;
        deflecting                  = 0;
        // Braked to fall steeply about 150 m on from the burst
        airFriction                 = -0.026;
        timeToLive                  = 30;
        fuseDistance                = 30;
        whistleDist                 = 16;
        typicalSpeed                = 300;
        caliber                     = 3.7;
        soundHit1[] = {"A3\Sounds_F\arsenal\explosives\shells\30mm40mm_shell_explosion_01.wss",1.7782794,1,1600};
        soundHit2[] = {"A3\Sounds_F\arsenal\explosives\shells\30mm40mm_shell_explosion_02.wss",1.7782794,1,1600};
        soundHit3[] = {"A3\Sounds_F\arsenal\explosives\shells\30mm40mm_shell_explosion_03.wss",1.7782794,1,1600};
        soundHit4[] = {"A3\Sounds_F\arsenal\explosives\shells\30mm40mm_shell_explosion_04.wss",1.7782794,1,1600};
        multiSoundHit[] = {"soundHit1",0.25,"soundHit2",0.25,"soundHit3",0.25,"soundHit4",0.25};
    };
    class fza_m257_flare: FlareCore
    {
        timeToLive                  = 100;
        model                       = "\A3\Weapons_F\Ammo\UGL_Flare";
        lightColor[]                = {1,0.8,0.7,0.5};
        smokeColor[]                = {1,1,1,0.4};
        effectFlare                 = "CounterMeasureFlare";
        brightness                  = 0.1;
        size                        = 3;
        triggerTime                 = 0.25;
        triggerSpeedCoef            = 1;
        audibleFire                 = 20;
        intensity                   = 1000000;
    };
    class fza_m278_flare: fza_m257_flare
    {
        irLight                     = 1;
        intensity                   = 300000;
    };
    class fza_flec_cluster: B_9x21_Ball
    {
        ace_frag_enabled            = 0;
        ace_frag_skip               = 1;
        
        hit                         = 6;
        indirectHit                 = 0;
        indirectHitRange            = 0;
        deflecting                  = 0;
        fuseDistance                = 50;
        effectFly                   = "fza_ah64_deploysmoke";

        class HitEffects: HitEffects
        {
            hitGroundSoft           = "fza_ah64_flechetteSoft";
            hitGroundRed            = "fza_ah64_flechetteRed";
            hitGroundHard           = "fza_ah64_flechetteHard";
            hitConcrete             = "fza_ah64_flechetteConcrete";
            hitBuilding             = "fza_ah64_flechetteBuilding";
        };
    };
};
