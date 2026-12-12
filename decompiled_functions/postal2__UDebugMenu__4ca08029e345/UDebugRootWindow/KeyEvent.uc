Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugRootWindow.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x9B
	if(__NFUN_130__(__NFUN_154__(int(Action), int(3)), __NFUN_154__(int(Key), int(85))))
	{
		// End:0x9B
		if(__NFUN_130__(__NFUN_119__(FPSPlayer(GetPlayerOwner()), none), FPSPlayer(GetPlayerOwner()).DebugEnabled()))
		{
			// End:0x9B
			if(bool(Master.BaseMenu.ViewportOwner.Actor.ConsoleCommand("ISKEYDOWN 17")))
			{
				bAllowConsole = false;
				__NFUN_113__('UWindows');
				return true;
			}
		}
	}
	return super.KeyEvent(Key, Action, Delta);
	return;
}
