Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControl.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	TabArea.WinTop = 0.0000000;
	TabArea.WinLeft = 0.0000000;
	// End:0x48
	if(bMultiLine)
	{
		TabArea.WinWidth = WinWidth;		
	}
	else
	{
		TabArea.WinWidth = __NFUN_175__(__NFUN_175__(__NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth), LookAndFeel.Size_ScrollbarWidth), float(10));
	}
	TabArea.LayoutTabs(C);
	WinHeight = __NFUN_174__(__NFUN_171__(LookAndFeel.Size_TabAreaHeight, float(TabArea.TabRows)), LookAndFeel.Size_TabAreaOverhangHeight);
	TabArea.WinHeight = WinHeight;
	super(UWindowDialogControl).BeforePaint(C, X, Y);
	return;
}
