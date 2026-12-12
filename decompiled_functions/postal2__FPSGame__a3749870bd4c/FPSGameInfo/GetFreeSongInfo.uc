Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.GetFreeSongInfo'
function GetFreeSongInfo()
{
	local int ReturnValue;

	i = 1;
	J0x07:

	// End:0x39 [Loop If]
	if(__NFUN_150__(i, 9))
	{
		// End:0x2F
		if(__NFUN_154__(SongInfos[i].RealHandle, 0))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
