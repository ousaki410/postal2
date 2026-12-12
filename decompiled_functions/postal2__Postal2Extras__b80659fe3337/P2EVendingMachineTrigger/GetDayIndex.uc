Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.GetDayIndex'
function GetDayIndex()
{
	local int ReturnValue;

	SingleGameInfo = P2GameInfoSingle(Level.Game);
	// End:0x4A
	if(__NFUN_130__(__NFUN_119__(SingleGameInfo, none), __NFUN_119__(SingleGameInfo.TheGameState, none)))
	{
		return SingleGameInfo.GetCurrentDay();
	}
	return 0;
	return;
}
