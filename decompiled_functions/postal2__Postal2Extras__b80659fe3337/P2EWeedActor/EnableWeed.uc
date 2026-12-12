Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeedActor.EnableWeed'
function EnableWeed()
{
	__NFUN_117__('Tick');
	// End:0xA3
	if(__NFUN_114__(WeedFireEmitter, none))
	{
		WeedFireEmitter = __NFUN_278__(Class'Postal2Extras.P2EWeedFireEmitter',,, __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, WeedFireOffset)));
		// End:0xA3
		if(__NFUN_119__(WeedFireEmitter, none))
		{
			WeedFireEmitter.__NFUN_113__('Burning');
			WeedFireEmitter.LifeSpan = WeedBurnTime;
			WeedFireEmitter.__NFUN_280__(__NFUN_175__(WeedBurnTime, __NFUN_174__(WeedFireEmitter.FadeTime, WeedFireEmitter.WaitAfterFadeTime)), false);
		}
	}
	return;
}
