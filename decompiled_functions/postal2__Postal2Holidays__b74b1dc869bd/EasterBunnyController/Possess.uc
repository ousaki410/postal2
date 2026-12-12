Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	aPawn.__NFUN_3970__(2);
	// End:0x39
	if(__NFUN_119__(EasterBunny(aPawn), none))
	{
		EasterBunny = EasterBunny(aPawn);
	}
	// End:0x66
	if(__NFUN_119__(EasterBunny, none))
	{
		EasterBunny.EasterBunnyController = self;
		EasterBunny.SetAnimRunning();		
	}
	else
	{
		LogDebug("ERROR: EasterBunny Pawn not found!");
	}
	// End:0xBD
	foreach __NFUN_304__(Class'Engine.PathNode', EntranceNode, EasterBunny.EntrancePathNodeTag)
	{
		// End:0xBC
		if(__NFUN_119__(EntranceNode, none))
		{
			// End:0xBD
			break;
		}		
	}	
	// End:0xEF
	if(__NFUN_114__(EntranceNode, none))
	{
		LogDebug("ERROR: No Entrance node found!");
	}
	AddTimer(0.5000000, 'FindPostalDude', false);
	AddTimer(TauntSoundInterval, 'PlayTauntDialog', true);
	return;
}
