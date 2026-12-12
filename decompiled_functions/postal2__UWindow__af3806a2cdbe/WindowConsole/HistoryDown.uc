Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.WindowConsole.HistoryDown'
function HistoryDown()
{
	History[int(__NFUN_173__(float(HistoryCur), float(16)))] = TypedStr;
	// End:0x4A
	if(__NFUN_150__(HistoryCur, HistoryBot))
	{
		TypedStr = History[int(__NFUN_173__(float(__NFUN_163__(HistoryCur)), float(16)))];		
	}
	else
	{
		TypedStr = "";
	}
	return;
}
