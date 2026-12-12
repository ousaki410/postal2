Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MenuShowing.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x32
	if(__NFUN_242__(WaitModal(), false))
	{
		// End:0x2F
		if(MyMenu.KeyEvent(Key, Action, Delta))
		{
			return true;
		}		
	}
	else
	{
		// End:0x4C
		if(HandleJoystick(Key, Action, Delta))
		{
			return true;
		}
	}
	return super.KeyEvent(Key, Action, Delta);
	return;
}
