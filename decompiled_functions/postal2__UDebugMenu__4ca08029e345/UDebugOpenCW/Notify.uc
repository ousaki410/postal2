Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugOpenCW.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	// End:0x64
	if(__NFUN_132__(__NFUN_130__(__NFUN_114__(C, OpenCombo), __NFUN_154__(int(E), 7)), __NFUN_130__(__NFUN_114__(C, UDebugOpenWindow(ParentWindow).OKButton), __NFUN_154__(int(E), 2))))
	{
		OpenURL();
	}
	return;
}
