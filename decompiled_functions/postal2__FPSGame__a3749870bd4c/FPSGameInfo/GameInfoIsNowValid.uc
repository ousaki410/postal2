Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local int i;

	bIsValid = true;
	i = 0;
	J0x0F:

	// End:0x6B [Loop If]
	if(__NFUN_150__(i, WaitingList.Length))
	{
		// End:0x61
		if(__NFUN_130__(__NFUN_119__(WaitingList[i], none), __NFUN_129__(WaitingList[i].bDeleteMe)))
		{
			WaitingList[i].GameInfoIsNowValid();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
