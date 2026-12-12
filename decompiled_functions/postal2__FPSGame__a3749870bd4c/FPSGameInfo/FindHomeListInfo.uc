Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.FindHomeListInfo'
function FindHomeListInfo()
{
	local name UseTag;

	i = 0;
	J0x07:

	// End:0x57 [Loop If]
	if(__NFUN_150__(i, HomeNodeLists.Length))
	{
		// End:0x4D
		if(__NFUN_254__(HomeNodeLists[i].Node.Tag, UseTag))
		{
			returninfo = HomeNodeLists[i];
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
