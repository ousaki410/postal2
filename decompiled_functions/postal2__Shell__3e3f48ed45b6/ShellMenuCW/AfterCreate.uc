Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AfterCreate'
function AfterCreate()
{
	local @NULL Child;

	super(UWindowWindow).AfterCreate();
	// End:0x9B
	if(bDoJitter)
	{
		JitterStartTime = Root.GetLevel().TimeSecondsAlways;
		Child = FirstChildWindow;
		J0x38:

		// End:0x9B [Loop If]
		if(__NFUN_119__(Child, none))
		{
			Child.SavedWinLeft = Child.WinLeft;
			Child.SavedWinTop = Child.WinTop;
			Child = Child.NextSiblingWindow;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x38;
		}
	}
	return;
}
