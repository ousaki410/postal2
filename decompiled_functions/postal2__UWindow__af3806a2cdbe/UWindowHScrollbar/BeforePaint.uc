Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHScrollbar.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	LeftButton.WinTop = 0.0000000;
	LeftButton.WinLeft = 0.0000000;
	LeftButton.WinWidth = LookAndFeel.Size_ScrollbarButtonHeight;
	LeftButton.WinHeight = LookAndFeel.Size_ScrollbarWidth;
	RightButton.WinTop = 0.0000000;
	RightButton.WinLeft = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarButtonHeight);
	RightButton.WinWidth = LookAndFeel.Size_ScrollbarButtonHeight;
	RightButton.WinHeight = LookAndFeel.Size_ScrollbarWidth;
	CheckRange();
	return;
}
