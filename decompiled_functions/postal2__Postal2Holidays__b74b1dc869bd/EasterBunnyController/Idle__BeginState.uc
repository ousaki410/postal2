Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.Idle.BeginState'
function BeginState()
{
	LogDebug("Entered Idle state...");
	Focus = PostalDude;
	// End:0x50
	if(__NFUN_151__(PostalDude.Health, 0))
	{
		AddTimer(IdleThinkDelay, 'IdleThink', true);		
	}
	else
	{
		__NFUN_113__('HumiliationPrep');
	}
	return;
}
