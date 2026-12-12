Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.CalcParticleNeed'
function CalcParticleNeed()
{
	local float particleratio;

	multpart = __NFUN_171__(0.7500000, Emitters[0].InitialParticlesPerSecond);
	pluspart = __NFUN_175__(Emitters[0].InitialParticlesPerSecond, multpart);
	NewMax = int(__NFUN_174__(__NFUN_171__(float(int(multpart)), particleratio), pluspart));
	Emitters[0].InitialParticlesPerSecond = float(NewMax);
	return;
}
