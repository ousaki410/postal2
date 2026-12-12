Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeedFireEmitter.Fading.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Emitters[0].StartSizeRange.X.Max, __NFUN_171__(__NFUN_171__(float(2), SizeChange), DeltaTime));
	__NFUN_184__(Emitters[0].StartSizeRange.X.Min, __NFUN_171__(SizeChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(VelZChange, DeltaTime));
	__NFUN_184__(Emitters[0].InitialParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	__NFUN_184__(Emitters[0].ParticlesPerSecond, __NFUN_171__(EmissionChange, DeltaTime));
	__NFUN_184__(Emitters[1].StartSizeRange.X.Max, __NFUN_171__(__NFUN_171__(float(2), SmokeSizeChange), DeltaTime));
	__NFUN_184__(Emitters[1].StartSizeRange.X.Min, __NFUN_171__(SmokeSizeChange, DeltaTime));
	__NFUN_184__(Emitters[1].StartVelocityRange.Z.Max, __NFUN_171__(SmokeVelZChange, DeltaTime));
	__NFUN_184__(Emitters[1].StartVelocityRange.Z.Min, __NFUN_171__(SmokeVelZChange, DeltaTime));
	__NFUN_184__(Emitters[1].InitialParticlesPerSecond, __NFUN_171__(SmokeEmissionChange, DeltaTime));
	__NFUN_184__(Emitters[1].ParticlesPerSecond, __NFUN_171__(SmokeEmissionChange, DeltaTime));
	return;
}
