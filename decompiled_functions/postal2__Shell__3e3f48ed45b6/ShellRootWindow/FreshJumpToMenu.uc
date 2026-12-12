Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.FreshJumpToMenu'
function FreshJumpToMenu()
{
	local Class MenuClass;

	// End:0x3E
	if(__NFUN_130__(__NFUN_119__(openWindow, none), __NFUN_129__(bClosing)))
	{
		bClosing = true;
		openWindow.Close();
		openWindow = none;
		bClosing = false;
	}
	// End:0x57
	if(__NFUN_151__(BackStack.Length, 0))
	{
		BackStack.Remove(0, BackStack.Length);
	}
	HideMenu();
	JumpToMenu(MenuClass);
	return;
}
