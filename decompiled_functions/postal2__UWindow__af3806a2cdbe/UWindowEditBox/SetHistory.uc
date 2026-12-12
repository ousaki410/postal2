Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.SetHistory'
function SetHistory()
{
	local bool bInHistory;

	bHistory = bInHistory;
	// End:0x4B
	if(__NFUN_130__(bHistory, __NFUN_114__(HistoryList, none)))
	{
		HistoryList = new (none) Class'UWindow.UWindowEditBoxHistory';
		HistoryList.SetupSentinel();
		CurrentHistory = none;		
	}
	else
	{
		// End:0x71
		if(__NFUN_130__(__NFUN_129__(bHistory), __NFUN_119__(HistoryList, none)))
		{
			HistoryList = none;
			CurrentHistory = none;
		}
	}
	return;
}
