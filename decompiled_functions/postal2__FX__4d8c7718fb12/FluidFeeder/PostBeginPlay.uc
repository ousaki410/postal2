Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	__NFUN_280__(0.2000000, true);
	NewSpawnPoint = Location;
	CollisionStart = Location;
	LastHitPos = Location;
	FTrail = none;
	Prev = none;
	Next = FTrail;
	InitFlow();
	return;
}
