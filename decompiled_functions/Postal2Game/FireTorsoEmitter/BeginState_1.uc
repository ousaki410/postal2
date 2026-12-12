Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.Fading.BeginState'
simulated function BeginState()
{
	// End:0x20
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.AttachToBone(self, 'MALE01 pelvis');
	}
	LifeSpan = __NFUN_174__(FadeTime, WaitAfterFadeTime);
	__NFUN_280__(FadeTime, false);
	SizeChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartSizeRange.X.Min), __NFUN_171__(float(2), FadeTime));
	VelZChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartVelocityRange.Z.Min), FadeTime);
	EmissionChange = __NFUN_172__(__NFUN_169__(Emitters[0].ParticlesPerSecond), __NFUN_171__(float(2), FadeTime));
	return;
}
