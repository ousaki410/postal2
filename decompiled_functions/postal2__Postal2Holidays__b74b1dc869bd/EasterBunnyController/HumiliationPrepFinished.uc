Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.HumiliationPrepFinished'
function HumiliationPrepFinished()
{
	// End:0x35
	if(IsDudeHeadOnGround())
	{
		HumiliationDest = GetDudeHeadLocation();
		// End:0x35
		if(__NFUN_218__(HumiliationDest, vect(0.0000000, 0.0000000, 0.0000000)))
		{
			__NFUN_113__('MoveTowardPlayersHead');
			return;
		}
	}
	__NFUN_113__('HumiliationDance');
	return;
}
