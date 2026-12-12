Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.Tick'
function Tick()
{
	local float Delta;

	// End:0x76
	if(__NFUN_281__('MenuShowing'))
	{
		super(UWindowRootWindow).Tick(Delta);
		// End:0x35
		if(__NFUN_119__(MyMenu, none))
		{
			MyMenu.DoTick(Delta);
		}
		// End:0x54
		if(__NFUN_119__(ModalWindow, none))
		{
			ModalWindow.DoTick(Delta);
		}
		// End:0x76
		if(__NFUN_130__(bPrecache, bDidPrecache))
		{
			bPrecache = false;
			HideMenu();
		}
	}
	// End:0x15E
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bDisabled, __NFUN_114__(MenuConnecting(MyMenu), none)), __NFUN_130__(__NFUN_119__(Root.ViewportOwner.Actor, none), __NFUN_119__(Root.GetLevel(), none))), __NFUN_155__(int(Root.GetLevel().LevelAction), int(3))), __NFUN_155__(int(Root.GetLevel().LevelAction), int(1))), __NFUN_132__(__NFUN_176__(Root.GetLevel().TimeSeconds, float(20)), __NFUN_177__(Root.GetLevel().TimeSeconds, DisableMenuTimer))))
	{
		EnableMenu();
	}
	return;
}
