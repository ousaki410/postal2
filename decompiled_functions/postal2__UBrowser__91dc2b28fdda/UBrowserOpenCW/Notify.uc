Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserOpenCW.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	// End:0x2A
	if(__NFUN_132__(__NFUN_114__(ParentWindow, none), __NFUN_114__(OpenCombo, none)))
	{
		return;
	}
	// End:0x7E
	if(__NFUN_132__(__NFUN_130__(__NFUN_114__(C, OpenCombo), __NFUN_154__(int(E), 7)), __NFUN_130__(__NFUN_114__(C, UBrowserOpenWindow(ParentWindow).OKButton), __NFUN_154__(int(E), 2))))
	{
		OpenURL();
	}
	OpenCombo.SetTextColor(TC);
	return;
}
