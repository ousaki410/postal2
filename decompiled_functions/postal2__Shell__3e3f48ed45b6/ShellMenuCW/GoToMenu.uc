Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.GoToMenu'
function GoToMenu()
{
	local Class clsMenu;

	shRoot = ShellRootWindow(Root);
	// End:0x89
	if(__NFUN_119__(shRoot, none))
	{
		LastX = Root.MouseX;
		LastY = Root.MouseY;
		__NFUN_536__();
		LookAndFeel.PlayBigSound(self);
		shRoot.GoToMenu(self.Class, clsMenu);
		OnCleanUp();
		return shRoot.MyMenu;
	}
	return none;
	return;
}
