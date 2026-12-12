Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireElephantHeadEmitter.Fading.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Emitters[0].StartSizeRange.X.Max, __NFUN_171__(__NFUN_171__(float(2), SizeChange), DeltaTime));
	__NFUN_184__(Emitters[0].StartSizeRange.X.Min, __NFUN_171__(SizeChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].InitialParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	__NFUN_184__(Emitters[0].ParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	return;
}
