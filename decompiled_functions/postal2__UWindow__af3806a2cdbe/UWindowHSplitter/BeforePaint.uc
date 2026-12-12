Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSplitter.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	// End:0x35
	if(__NFUN_130__(__NFUN_181__(OldWinWidth, WinWidth), __NFUN_129__(bRightGrow)))
	{
		SplitPos = __NFUN_175__(__NFUN_174__(SplitPos, WinWidth), OldWinWidth);
	}
	SplitPos = __NFUN_246__(SplitPos, MinWinWidth, __NFUN_175__(__NFUN_175__(WinWidth, float(7)), MinWinWidth));
	// End:0x7D
	if(__NFUN_181__(MaxSplitPos, float(0)))
	{
		SplitPos = __NFUN_246__(SplitPos, 0.0000000, MaxSplitPos);
	}
	NewW = SplitPos;
	NewH = WinHeight;
	// End:0xDE
	if(__NFUN_132__(__NFUN_181__(NewH, LeftClientWindow.WinHeight), __NFUN_181__(NewW, LeftClientWindow.WinWidth)))
	{
		LeftClientWindow.SetSize(NewW, NewH);
	}
	LeftClientWindow.WinTop = 0.0000000;
	LeftClientWindow.WinLeft = 0.0000000;
	NewW = __NFUN_175__(__NFUN_175__(WinWidth, SplitPos), float(7));
	// End:0x169
	if(__NFUN_132__(__NFUN_181__(NewH, RightClientWindow.WinHeight), __NFUN_181__(NewW, RightClientWindow.WinWidth)))
	{
		RightClientWindow.SetSize(NewW, NewH);
	}
	RightClientWindow.WinTop = 0.0000000;
	RightClientWindow.WinLeft = __NFUN_174__(SplitPos, float(7));
	OldWinWidth = WinWidth;
	return;
}
