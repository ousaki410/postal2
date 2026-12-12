Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MenuShowing.BeginState'
function BeginState()
{
	local string CurRes;

	bAllowConsole = false;
	CurRes = ViewportOwner.Actor.ConsoleCommand("GetCurrentRes");
	// End:0x77
	if(IsBelowMinRes(CurRes))
	{
		SetLowGameRes(CurRes);
		ViewportOwner.Actor.ConsoleCommand(__NFUN_112__("SetRes ", MinRes));
	}
	// End:0x9E
	if(__NFUN_130__(__NFUN_129__(bAllowConsole), __NFUN_119__(MyMenu, none)))
	{
		MyMenu.ShowWindow();
	}
	super.BeginState();
	return;
}
