Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	MyAnimalClass = Class<AnimalPawn>(DynamicLoadObject(AnimalClassString, Class'Core.Class'));
	Mass = __NFUN_174__(__NFUN_171__(__NFUN_195__(), Mass), Mass);
	// End:0x5F
	if(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismembermentPhysics))
	{
		__NFUN_262__(false, false, false);
	}
	MultiplayerSetupDestruction();
	// End:0xAD
	if(__NFUN_176__(P2GameInfo(Level.Game).LimbsLifetimeMax, default.LifeSpan))
	{
		LifeSpan = P2GameInfo(Level.Game).LimbsLifetimeMax;
	}
	return;
}
