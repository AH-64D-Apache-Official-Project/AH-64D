class CfgCloudlets
{
    class Default;
    class Missile4;
    class ObjectDestructionRefract;
    class ImpactDust2;
    class fzaHydraTrailSmoke: Missile4
    {
        weight = 1;
        rubbing= 0.5;
        color[]=
        {
            {0.06,0.04,0.04, 0.06}
        };
    };
    class hellfireHeatBlur: ObjectDestructionRefract
    {
        weight = 1;
        rubbing= 0;
        size[] = {1.8,2.4};
    };
    class hydraHeatBlur : hellfireHeatBlur
    {
        size[] = {0.25,0.5};
    };
    // One from each flechette as it is released, overlapping as one large puff
    class fza_ah64_redSmoke: Default
    {
        angleVar = 1;
        animationSpeed[] = {0.6,0.3};
        animationSpeedCoef = 1;
        circleRadius = 0;
        circleVelocity[] = {0,0,0};
        color[] = {{1,0.06,0.06,1},{1,0.08,0.08,0.8},{1,0.1,0.1,0.45},{1,0.1,0.1,0}};
        interval = 1;
        lifeTime = 8;
        lifeTimeVar = 1;
        moveVelocityVar[] = {0.3,0.3,0.3};
        particleFSNtieth = 16;
        particleFSIndex = 7;
        particleFSFrameCount = 48;
        particleFSLoop = 1;
        particleShape = "\A3\data_f\ParticleEffects\Universal\Universal";
        particleType = "Billboard";
        position[] = {0,0,0};
        positionVar[] = {2,2,2};
        randomDirectionIntensity = 0.2;
        randomDirectionIntensityVar = 0;
        randomDirectionPeriod = 0.1;
        randomDirectionPeriodVar = 0;
        rotationVelocity = 1;
        rotationVelocityVar = 20;
        rubbing = 0.05;
        size[] = {5,9,11,12};
        sizeCoef = 1;
        sizeVar = 0.3;
        timerPeriod = 1;
        volume = 1;
        weight = 1.2777;
    };
    // About 38 puffs, each within 4 m of the impact along the surface
    class fza_ah64_impactDust: fza_ah64_redSmoke
    {
        color[] = {{0.3,0.25,0.19,0.6},{0.32,0.27,0.21,0.4},{0.34,0.29,0.23,0.18},{0.34,0.29,0.23,0}};
        interval = 0.01;
        lifeTime = 5;
        lifeTimeVar = 0.5;
        moveVelocity[] = {0,2,0};
        moveVelocityVar[] = {1,1,1};
        positionVar[] = {1,0.4,1};
        size[] = {2,5,7,8};
    };
    class fza_ah64_flechetteDust: ImpactDust2
    {
        interval = 0.0025;
        lifeTime = "0.8 + (1.2 * dustness)";
        lifeTimeVar = 0.3;
        positionVar[] = {"4 * (1 - surfNormalX * surfNormalX)","4 * (1 - surfNormalY * surfNormalY)","4 * (1 - surfNormalZ * surfNormalZ)"};
        size[] = {0.35,1.3};
        sizeVar = 0.3;
        color[] =
        {
            {0.5,0.42,0.34,"(0.2 * dustness) + 0.6"},
            {0.5,0.42,0.34,"(0.2 * dustness) + 0.35"},
            {0.5,0.42,0.34,"(0.1 * dustness) + 0.12"},
            {0.5,0.42,0.34,0}
        };
    };
    class fza_ah64_flechetteDustLow: fza_ah64_flechetteDust
    {
        interval = 0.005;
    };
    class fza_ah64_flechetteDustRed: fza_ah64_flechetteDust
    {
        color[] =
        {
            {0.5,0.35,0.21,"(0.2 * dustness) + 0.6"},
            {0.5,0.35,0.21,"(0.2 * dustness) + 0.35"},
            {0.5,0.35,0.21,"(0.1 * dustness) + 0.12"},
            {0.5,0.35,0.21,0}
        };
    };
    class fza_ah64_flechetteDustRedLow: fza_ah64_flechetteDustRed
    {
        interval = 0.005;
    };
    class fza_ah64_flechetteDustGrey: fza_ah64_flechetteDust
    {
        lifeTime = 1;
        color[] = {{0.33,0.33,0.35,0.5},{0.33,0.33,0.35,0.28},{0.33,0.33,0.35,0.1},{0.33,0.33,0.35,0}};
    };
    class fza_ah64_flechetteDustGreyLow: fza_ah64_flechetteDustGrey
    {
        interval = 0.005;
    };
};

class fza_hellfirelight
{
    class motorLight
    {
        simulation = "light";
        type = "RocketLight";
        position[] = {0,0,0};
        intensity = 0.01;
        interval = 1;
        lifeTime = 1;
    };
    class heatblur
    {
        simulation = "particles";
        type = "hellfireHeatBlur";
        lifeTime = 3;
    };
};
class fza_hydraEffect
{
    class motorLight
    {
        simulation = "light";
        type = "RocketLight";
        position[] = {0,0,0};
        intensity = 0.01;
        interval = 1;
        lifeTime = 1;
    };
    class heatblur
    {
        simulation = "particles";
        type = "hydraHeatBlur";
        lifeTime = 0.5;
    };
    class trailSmoke
    {
        simulation = "particles";
        type = "fzaHydraTrailSmoke";
        position[] = {0,0,0};
        intensity = 0.005;
        interval = 1;
        lifeTime = 1;
    };
};
class fza_ah64_deploysmoke
{
    class MissileEffects1
    {
        simulation = "particles";
        type = "fza_ah64_redSmoke";
        position[] = {0,0,0};
        intensity = 1;
        interval = 1;
        lifeTime = 0.01;
    };
};

// A flechette's usual impact, with puffs around it for the flechettes that are not real. The game ignores inherited
// emitters, so each effect lists its own.
#define FLECHETTE_EMITTER(NAME,TYPE) class NAME {simulation = "particles"; type = TYPE; position[] = {0,0,0}; intensity = 1; interval = 1; lifeTime = 1;}
#define FLECHETTE_EMITTER_AT(NAME,TYPE,QUALITY) class NAME {simulation = "particles"; type = TYPE; position[] = {0,0,0}; qualityLevel = QUALITY; intensity = 1; interval = 1; lifeTime = 1;}
#define FLECHETTE_GROUND(DUST,DUST_LOW) \
    FLECHETTE_EMITTER_AT(ImpactDust1,DUST,2); \
    FLECHETTE_EMITTER_AT(ImpactDust1Med,DUST,1); \
    FLECHETTE_EMITTER_AT(ImpactDust1Low,DUST_LOW,0); \
    FLECHETTE_EMITTER(ImpactDustWater1,"ImpactDustWater2"); \
    FLECHETTE_EMITTER_AT(ImpactConcrete,"ImpactConcrete",2); \
    FLECHETTE_EMITTER_AT(ImpactConcreteMed,"ImpactConcrete",1)
#define FLECHETTE_PUFFS(PUFFS,PUFFS_LOW) \
    FLECHETTE_EMITTER_AT(Puffs,PUFFS,2); \
    FLECHETTE_EMITTER_AT(PuffsMed,PUFFS,1); \
    FLECHETTE_EMITTER_AT(PuffsLow,PUFFS_LOW,0)

class fza_ah64_flechetteSoft
{
    FLECHETTE_GROUND("ImpactDust2","ImpactDust2Low");
    FLECHETTE_EMITTER(ImpactEffectsSmall06,"ImpactSandSmoke2");
    FLECHETTE_PUFFS("fza_ah64_flechetteDust","fza_ah64_flechetteDustLow");
};
class fza_ah64_flechetteRed
{
    FLECHETTE_GROUND("ImpactDust2Red","ImpactDust2RedLow");
    FLECHETTE_EMITTER(ImpactEffectsSmall06,"ImpactSandSmoke2Red");
    FLECHETTE_PUFFS("fza_ah64_flechetteDustRed","fza_ah64_flechetteDustRedLow");
};
class fza_ah64_flechetteHard
{
    FLECHETTE_GROUND("ImpactDust2","ImpactDust2Low");
    FLECHETTE_PUFFS("fza_ah64_flechetteDust","fza_ah64_flechetteDustLow");
};
class fza_ah64_flechetteConcrete
{
    FLECHETTE_EMITTER(ImpactDust,"ImpactDustConcrete");
    FLECHETTE_EMITTER(ImpactDust2,"ImpactDustConcrete2");
    FLECHETTE_PUFFS("fza_ah64_flechetteDustGrey","fza_ah64_flechetteDustGreyLow");
};
class fza_ah64_flechetteBuilding
{
    FLECHETTE_EMITTER_AT(ImpactDust1,"ImpactDustPlaster",2);
    FLECHETTE_EMITTER_AT(ImpactDust1Med,"ImpactDustPlaster",1);
    FLECHETTE_EMITTER_AT(ImpactDust1Low,"ImpactDustPlasterLow",0);
    FLECHETTE_EMITTER_AT(ImpactConcreteWall01,"ImpactConcreteWall1",2);
    FLECHETTE_EMITTER_AT(ImpactConcreteWall02,"ImpactConcreteWall2",2);
    FLECHETTE_EMITTER_AT(ImpactConcreteWall02Med,"ImpactConcreteWall2",1);
    FLECHETTE_EMITTER_AT(ImpactConcreteWall03,"ImpactConcreteWall3",2);
    FLECHETTE_EMITTER_AT(ImpactConcreteWall03Med,"ImpactConcreteWall3",1);
    FLECHETTE_PUFFS("fza_ah64_flechetteDustGrey","fza_ah64_flechetteDustGreyLow");
};
