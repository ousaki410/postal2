Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthCloud.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	RadVel = __NFUN_172__(__NFUN_175__(__NFUN_172__(CollisionRadius, float(2)), DamageDistMag), float(10));
	VelocityMax = Emitters[0].MaxAbsVelocity;
	return;
}
