Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowVScrollbar.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	UpButton.WinTop = 0.0000000;
	UpButton.WinLeft = 0.0000000;
	UpButton.WinWidth = LookAndFeel.Size_ScrollbarWidth;
	UpButton.WinHeight = LookAndFeel.Size_ScrollbarButtonHeight;
	DownButton.WinTop = __NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarButtonHeight);
	DownButton.WinLeft = 0.0000000;
	DownButton.WinWidth = LookAndFeel.Size_ScrollbarWidth;
	DownButton.WinHeight = LookAndFeel.Size_ScrollbarButtonHeight;
	CheckRange();
	return;
}
