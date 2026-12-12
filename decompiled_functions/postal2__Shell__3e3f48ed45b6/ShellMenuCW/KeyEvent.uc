Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x1A
	if(HandleJoystick(Key, Action, Delta))
	{
		return true;
	}
	// End:0x37
	if(__NFUN_154__(int(Action), int(1)))
	{
		HandleSeekritCode(int(Key));
	}
	// End:0x101
	if(__NFUN_154__(int(Action), int(3)))
	{
		switch(Key)
		{
			// End:0xFE
			case 27:
				// End:0x9D
				if(__NFUN_130__(__NFUN_119__(ShellRootWindow(Root), none), __NFUN_119__(ShellRootWindow(Root).openWindow, none)))
				{
					ShellRootWindow(Root).openWindow.Close();
					return true;
				}
				i = 0;
				J0xA4:

				// End:0xFC [Loop If]
				if(__NFUN_150__(i, MenuItems.Length))
				{
					choice = ShellMenuChoice(MenuItems[i].Window);
					// End:0xF2
					if(__NFUN_119__(choice, none))
					{
						// End:0xF2
						if(choice.bCancel)
						{
							GoBack();
						}
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0xA4;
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
