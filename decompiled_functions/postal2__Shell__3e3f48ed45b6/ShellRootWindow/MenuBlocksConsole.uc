Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MenuBlocksConsole'
function MenuBlocksConsole()
{
	local bool ReturnValue;

	// End:0x4B
	if(IsMenuShowing())
	{
		// End:0x16
		if(__NFUN_119__(openWindow, none))
		{
			return true;
		}
		// End:0x4B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MyMenu, none), MyMenu.WindowIsVisible()), MyMenu.bBlockConsole))
		{
			return true;
		}
	}
	return false;
	return;
}
