Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.KeyEvent'
function KeyEvent()
{
	local byte Key;

	bUseSuper = true;
	// End:0xDA
	if(__NFUN_154__(int(Action), int(3)))
	{
		switch(Key)
		{
			// End:0xD7
			case 27:
				// End:0x6E
				if(__NFUN_130__(__NFUN_119__(ShellRootWindow(Root), none), __NFUN_119__(ShellRootWindow(Root).openWindow, none)))
				{
					ShellRootWindow(Root).openWindow.Close();
					return true;
				}
				i = 0;
				J0x75:

				// End:0xD5 [Loop If]
				if(__NFUN_150__(i, MenuItems.Length))
				{
					choice = ShellMenuChoice(MenuItems[i].Window);
					// End:0xCB
					if(__NFUN_119__(choice, none))
					{
						// End:0xCB
						if(choice.bCancel)
						{
							MaybeGoBack();
							bUseSuper = false;
						}
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x75;
				}
				return true;
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		// End:0xF9
		if(bUseSuper)
		{
			return super.KeyEvent(Key, Action, Delta);
		}
		return;
	}
}
