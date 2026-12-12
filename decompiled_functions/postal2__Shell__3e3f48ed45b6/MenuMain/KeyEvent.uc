Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x1A
	if(HandleJoystick(Key, Action, Delta))
	{
		return true;
	}
	// End:0x58
	if(__NFUN_154__(int(Action), int(3)))
	{
		switch(Key)
		{
			// End:0x55
			case 27:
				// End:0x53
				if(ShellRootWindow(Root).bMainMenuShownViaESC)
				{
					HideMenu();
				}
				return true;
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		return false;
		return;
	}
}
