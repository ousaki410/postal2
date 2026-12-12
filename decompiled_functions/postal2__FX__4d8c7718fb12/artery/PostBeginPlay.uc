Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.artery.PostBeginPlay'
function PostBeginPlay()
{
	ZRangeDelta = int(__NFUN_172__(Emitters[0].StartVelocityRange.Z.Max, float(15)));
	ZRangeMinBeforeChange = int(__NFUN_172__(Emitters[0].StartVelocityRange.Z.Max, float(2)));
	StartMaxParticles = Emitters[0].MaxParticles;
	StartParticlesPerSecond = int(Emitters[0].ParticlesPerSecond);
	StartZRangeMax = int(Emitters[0].StartVelocityRange.Z.Max);
	StartZRangeMin = int(Emitters[0].StartVelocityRange.Z.Min);
	return;
}
