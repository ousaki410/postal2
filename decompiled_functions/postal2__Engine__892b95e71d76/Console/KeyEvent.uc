Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Console.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x11
	if(__NFUN_129__(bGotKeyBindings))
	{
		UpdateKeyBinding();
	}
	// End:0x88
	if(__NFUN_130__(__NFUN_130__(IsConsoleAllowed(), __NFUN_154__(int(Key), int(ConsoleKey))), __NFUN_154__(int(Action), int(3))))
	{
		// End:0x88
		if(__NFUN_129__(bool(Master.BaseMenu.ViewportOwner.Actor.ConsoleCommand("ISKEYDOWN 18"))))
		{
			ConsoleOpen();
			return true;
		}
	}
	// End:0xC0
	if(__NFUN_130__(__NFUN_130__(IsConsoleAllowed(), __NFUN_154__(int(Key), int(TypingKey))), __NFUN_154__(int(Action), int(3))))
	{
		Type();
		return true;
	}
	return false;
	return;
}
