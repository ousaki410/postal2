Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.DudeShouldBeBandaged'
function DudeShouldBeBandaged()
{
	local bool ReturnValue;

	// End:0x3B
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(TheGameState, none), __NFUN_153__(TheGameState.CurrentDay, 5)), __NFUN_150__(TheGameState.CurrentDay, 11)))
	{
		return true;
	}
	return false;
	return;
}
