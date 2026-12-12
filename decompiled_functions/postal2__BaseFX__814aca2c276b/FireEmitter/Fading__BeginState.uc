Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.Fading.BeginState'
simulated function BeginState()
{
	__NFUN_280__(FadeTime, false);
	VelZChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartVelocityRange.Z.Min), FadeTime);
	EmissionChange = __NFUN_172__(__NFUN_169__(Emitters[0].ParticlesPerSecond), __NFUN_171__(float(2), FadeTime));
	// End:0x7F
	if(__NFUN_119__(MySmoke, none))
	{
		MySmoke.__NFUN_113__('Fading');
		__NFUN_278__(Class'BaseFX.FireEmitterTalk', MySmoke);
	}
	return;
}
