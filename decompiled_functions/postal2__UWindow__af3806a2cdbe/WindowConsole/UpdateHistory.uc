Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.UpdateHistory'
function UpdateHistory()
{
	History[int(__NFUN_173__(float(__NFUN_165__(HistoryCur)), float(16)))] = TypedStr;
	// End:0x33
	if(__NFUN_151__(HistoryCur, HistoryBot))
	{
		__NFUN_165__(HistoryBot);
	}
	// End:0x58
	if(__NFUN_153__(__NFUN_147__(HistoryCur, HistoryTop), 16))
	{
		HistoryTop = __NFUN_146__(__NFUN_147__(HistoryCur, 16), 1);
	}
	return;
}
