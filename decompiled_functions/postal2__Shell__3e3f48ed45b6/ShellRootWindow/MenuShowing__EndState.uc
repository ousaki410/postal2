Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MenuShowing.EndState'
function EndState()
{
	local string CurrentRes;

	// End:0x1A
	if(__NFUN_119__(MyMenu, none))
	{
		MyMenu.HideWindow();
	}
	super.EndState();
	bVisible = true;
	// End:0x39
	if(bDisabled)
	{
		bRequiresTick = true;
	}
	// End:0x6F
	if(__NFUN_123__(GetLowGameRes(), ""))
	{
		ViewportOwner.Actor.ConsoleCommand(__NFUN_112__("SetRes ", LowGameRes));
	}
	bAllowConsole = true;
	return;
}
