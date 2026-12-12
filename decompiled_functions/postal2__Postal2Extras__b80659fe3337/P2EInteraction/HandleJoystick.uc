Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.HandleJoystick'
function HandleJoystick()
{
	local byte Key;

	Root = UWindowRootWindow(Master.BaseMenu);
	// End:0x82
	if(__NFUN_130__(__NFUN_154__(int(Action), int(4)), __NFUN_132__(__NFUN_154__(int(Key), int(240)), __NFUN_154__(int(Key), int(241)))))
	{
		Class'UWindow.JoyMouseInteraction'.static.StaticMoveMouse(Root.ViewportOwner.Actor, Key, Action, Delta);
	}
	// End:0x2B5
	if(__NFUN_154__(int(Action), int(1)))
	{
		// End:0xDE
		if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuButton")), "1"))
		{
			execMenuButton();			
		}
		else
		{
			// End:0x12D
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "ConfirmButton")), "1"))
			{
				execConfirmButton();				
			}
			else
			{
				// End:0x179
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "BackButton")), "1"))
				{
					execBackButton();					
				}
				else
				{
					// End:0x1C7
					if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuUpButton")), "1"))
					{
						execMenuUpButton();						
					}
					else
					{
						// End:0x217
						if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuDownButton")), "1"))
						{
							execMenuDownButton();							
						}
						else
						{
							// End:0x267
							if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuLeftButton")), "1"))
							{
								execMenuLeftButton();								
							}
							else
							{
								// End:0x2B5
								if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuRightButton")), "1"))
								{
									execMenuRightButton();
								}
							}
						}
					}
				}
			}
		}
	}
	return false;
	return;
}
