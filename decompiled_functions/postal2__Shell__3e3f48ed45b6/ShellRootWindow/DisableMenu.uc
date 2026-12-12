Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.DisableMenu'
function DisableMenu()
{
	// End:0x0B
	if(bDisabled)
	{
		return;
	}
	// End:0x3F
	if(__NFUN_130__(IsMenuShowing(), __NFUN_132__(__NFUN_114__(MyMenu, none), __NFUN_114__(MenuConnecting(MyMenu), none))))
	{
		Close();
		HideMenu();
	}
	DisableMenuTimer = __NFUN_174__(Root.GetLevel().TimeSeconds, float(20));
	bDisabled = true;
	bRequiresTick = true;
	return;
}
