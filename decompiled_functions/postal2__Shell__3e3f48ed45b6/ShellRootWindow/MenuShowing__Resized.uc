Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MenuShowing.Resized'
function Resized()
{
	// End:0xA8
	if(__NFUN_119__(MyMenu, none))
	{
		MyMenu.WinLeft = __NFUN_175__(__NFUN_174__(WinLeft, __NFUN_172__(WinWidth, float(2))), __NFUN_172__(MyMenu.GetMenuWidth(), float(2)));
		MyMenu.WinTop = __NFUN_175__(__NFUN_174__(WinTop, __NFUN_172__(WinHeight, float(2))), __NFUN_172__(MyMenu.GetContentHeight(), float(2)));
		MyMenu.SetSize(MyMenu.GetMenuWidth(), MyMenu.GetMenuHeight());
	}
	super(UWindowRootWindow).Resized();
	return;
}
