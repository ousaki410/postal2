Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ShadowProjector.PostBeginPlay'
simulated event PostBeginPlay()
{
	AttachProjector();
	// End:0x18
	if(bLevelStatic)
	{
		AbandonProjector();
		__NFUN_279__();
	}
	// End:0x27
	if(bProjectActor)
	{
		__NFUN_262__(true, false, false);
	}
	ShadowTexture = new (Level) Class'Engine.ShadowBitmapMaterial';
	ProjTexture = ShadowTexture;
	__NFUN_117__('Tick');
	return;
}
