Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPageControl.InsertPage'
function InsertPage()
{
	local @NULL BeforePage;

	// End:0x1C
	if(__NFUN_114__(BeforePage, none))
	{
		return AddPage(Caption, PageClass);
	}
	P = UWindowPageControlPage(InsertTab(BeforePage, Caption));
	P.Page = UWindowPageWindow(CreateWindow(PageClass, 0.0000000, __NFUN_175__(TabArea.WinHeight, float(__NFUN_147__(LookAndFeel.TabSelectedM.H, LookAndFeel.TabUnselectedM.H))), WinWidth, __NFUN_175__(WinHeight, __NFUN_175__(TabArea.WinHeight, float(__NFUN_147__(LookAndFeel.TabSelectedM.H, LookAndFeel.TabUnselectedM.H)))),,, ObjectName));
	P.Page.OwnerTab = P;
	// End:0x129
	if(__NFUN_119__(P, SelectedTab))
	{
		P.Page.HideWindow();		
	}
	else
	{
		// End:0x17E
		if(__NFUN_130__(__NFUN_119__(UWindowPageControlPage(SelectedTab), none), WindowIsVisible()))
		{
			UWindowPageControlPage(SelectedTab).Page.ShowWindow();
			UWindowPageControlPage(SelectedTab).Page.BringToFront();
		}
	}
	return P;
	return;
}
