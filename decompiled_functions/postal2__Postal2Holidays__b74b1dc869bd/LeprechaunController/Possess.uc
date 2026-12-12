Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	// End:0x26
	if(__NFUN_177__(__NFUN_195__(), LeprechaunSpawnChance))
	{
		aPawn.__NFUN_279__();
		__NFUN_279__();
	}
	// End:0x49
	if(__NFUN_119__(LeprechaunGary(aPawn), none))
	{
		LeprechaunGary = LeprechaunGary(aPawn);		
	}
	else
	{
		__NFUN_279__();
	}
	// End:0x67
	if(__NFUN_119__(LeprechaunGary, none))
	{
		LeprechaunGary.LeprechaunController = self;
	}
	// End:0xA2
	if(bRandomizeStartLocation)
	{
		RandStart = GetRandomPathNode(true);
		// End:0xA2
		if(__NFUN_119__(RandStart, none))
		{
			Pawn.__NFUN_267__(RandStart.Location);
		}
	}
	aPawn.__NFUN_3970__(2);
	__NFUN_113__('Idle');
	return;
}
