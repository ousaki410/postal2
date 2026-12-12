Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeedFireEmitter.Fading.BeginState'
function BeginState()
{
	LifeSpan = __NFUN_174__(FadeTime, WaitAfterFadeTime);
	__NFUN_280__(FadeTime, false);
	SizeChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartSizeRange.X.Min), __NFUN_171__(float(2), FadeTime));
	VelZChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartVelocityRange.Z.Min), FadeTime);
	EmissionChange = __NFUN_171__(__NFUN_172__(__NFUN_169__(Emitters[0].ParticlesPerSecond), float(2)), FadeTime);
	SmokeSizeChange = __NFUN_172__(__NFUN_169__(Emitters[1].StartSizeRange.X.Min), __NFUN_171__(float(2), FadeTime));
	SmokeVelZChange = __NFUN_172__(__NFUN_169__(Emitters[1].StartVelocityRange.Z.Min), FadeTime);
	SmokeEmissionChange = __NFUN_171__(__NFUN_172__(__NFUN_169__(Emitters[1].ParticlesPerSecond), float(2)), FadeTime);
	return;
}
