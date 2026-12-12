Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireElephantEmitter.Fading.BeginState'
function BeginState()
{
	MyPawn.AttachToBone(self, 'Bip01 Spine1');
	LifeSpan = __NFUN_174__(FadeTime, WaitAfterFadeTime);
	__NFUN_280__(FadeTime, false);
	SizeChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartSizeRange.X.Min), __NFUN_171__(float(2), FadeTime));
	VelZChange = __NFUN_172__(__NFUN_169__(Emitters[0].StartVelocityRange.Z.Min), FadeTime);
	EmissionChange = __NFUN_172__(__NFUN_169__(Emitters[0].ParticlesPerSecond), __NFUN_171__(float(2), FadeTime));
	return;
}
