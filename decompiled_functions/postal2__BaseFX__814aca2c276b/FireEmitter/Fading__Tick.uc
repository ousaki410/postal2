Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.Fading.Tick'
simulated function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].InitialParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	__NFUN_184__(Emitters[0].ParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	return;
}
