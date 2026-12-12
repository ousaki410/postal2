Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.GoToPasswordWindow'
function GoToPasswordWindow()
{
	local string URL;

	// End:0x1F
	if(__NFUN_119__(MenuError(MyMenu), none))
	{
		MyMenu.Close();
	}
	// End:0x36
	if(IsGameMenu())
	{
		FreshJumpToMenu(Class'Shell.MenuGameMulti');		
	}
	else
	{
		FreshJumpToMenu(Class'Shell.MenuMulti');
	}
	GoToMenu(MyMenu.Class, Class'Shell.MenuPassword');
	MenuPassword(MyMenu).URL = URL;
	LastConfirmTime = 0.0000000;
	LastBackTime = 0.0000000;
	return;
}
