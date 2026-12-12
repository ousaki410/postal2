Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.HandleJoystick'
function HandleJoystick()
{
	local byte Key;

	// End:0x6C
	if(__NFUN_130__(__NFUN_154__(int(Action), int(4)), __NFUN_132__(__NFUN_154__(int(Key), int(240)), __NFUN_154__(int(Key), int(241)))))
	{
		Class'UWindow.JoyMouseInteraction'.static.StaticMoveMouse(Root.ViewportOwner.Actor, Key, Action, Delta);		
	}
	else
	{
		// End:0xBD
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_153__(int(Key), int(200)), __NFUN_152__(int(Key), int(215))), __NFUN_154__(int(Action), int(1))), __NFUN_155__(int(JoyRepeatKey), int(Key))))
		{
			bShouldRepeat = true;
		}
	}
	// End:0x45F
	if(__NFUN_154__(int(Action), int(1)))
	{
		// End:0x12A
		if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuButton")), "1"))
		{
			Root.bUsingJoystick = true;
			execMenuButton();			
		}
		else
		{
			// End:0x1D1
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "ConfirmButton")), "1"))
			{
				// End:0x1CE
				if(__NFUN_177__(__NFUN_175__(GetLevel().TimeSecondsAlways, Root.LastConfirmTime), 0.1000000))
				{
					Root.bUsingJoystick = true;
					Root.LastConfirmTime = GetLevel().TimeSecondsAlways;
					execConfirmButton();
				}				
			}
			else
			{
				// End:0x275
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "BackButton")), "1"))
				{
					// End:0x272
					if(__NFUN_177__(__NFUN_175__(GetLevel().TimeSecondsAlways, Root.LastBackTime), 0.1000000))
					{
						Root.bUsingJoystick = true;
						Root.LastBackTime = GetLevel().TimeSecondsAlways;
						execBackButton();
					}					
				}
				else
				{
					// End:0x2DC
					if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuUpButton")), "1"))
					{
						Root.bUsingJoystick = true;
						execMenuUpButton();
						bHoldMenuButton = true;						
					}
					else
					{
						// End:0x345
						if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuDownButton")), "1"))
						{
							Root.bUsingJoystick = true;
							execMenuDownButton();
							bHoldMenuButton = true;							
						}
						else
						{
							// End:0x3AE
							if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuLeftButton")), "1"))
							{
								Root.bUsingJoystick = true;
								execMenuLeftButton();
								bHoldMenuButton = true;								
							}
							else
							{
								// End:0x415
								if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuRightButton")), "1"))
								{
									Root.bUsingJoystick = true;
									execMenuRightButton();
									bHoldMenuButton = true;
								}
							}
						}
					}
				}
			}
		}
		// End:0x45F
		if(bHoldMenuButton)
		{
			MenuRepeatStart = GetLevel().TimeSecondsAlways;
			JoyRepeatKey = Key;
			JoyRepeatStart = default.JoyRepeatTime;
			JoyRepeatLast = default.JoyRepeatDelay;
			JoyRepeatDelay = default.JoyRepeatDelay;
		}
	}
	// End:0x5CF
	if(__NFUN_154__(int(Action), int(3)))
	{
		JoyRepeatKey = 0;
		// End:0x4C7
		if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuUpButton")), "1"))
		{
			bHoldMenuButton = true;			
		}
		else
		{
			// End:0x519
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuDownButton")), "1"))
			{
				bHoldMenuButton = true;				
			}
			else
			{
				// End:0x56B
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuLeftButton")), "1"))
				{
					bHoldMenuButton = true;					
				}
				else
				{
					// End:0x5BB
					if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuRightButton")), "1"))
					{
						bHoldMenuButton = true;
					}
				}
			}
		}
		// End:0x5CF
		if(bHoldMenuButton)
		{
			MenuRepeatStart = 0.0000000;
		}
	}
	// End:0x7EE
	if(__NFUN_130__(__NFUN_130__(__NFUN_181__(MenuRepeatStart, float(0)), __NFUN_154__(int(Action), int(2))), __NFUN_179__(__NFUN_175__(GetLevel().TimeSecondsAlways, MenuRepeatStart), MenuRepeatTime)))
	{
		// End:0x7EE
		if(__NFUN_179__(__NFUN_175__(GetLevel().TimeSecondsAlways, MenuRepeatLast), MenuRepeatDelay))
		{
			// End:0x697
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuUpButton")), "1"))
			{
				Root.bUsingJoystick = true;
				execMenuUpButton();
				bHoldMenuButton = true;				
			}
			else
			{
				// End:0x700
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuDownButton")), "1"))
				{
					Root.bUsingJoystick = true;
					execMenuDownButton();
					bHoldMenuButton = true;					
				}
				else
				{
					// End:0x769
					if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuLeftButton")), "1"))
					{
						Root.bUsingJoystick = true;
						execMenuLeftButton();
						bHoldMenuButton = true;						
					}
					else
					{
						// End:0x7D0
						if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuRightButton")), "1"))
						{
							Root.bUsingJoystick = true;
							execMenuRightButton();
							bHoldMenuButton = true;
						}
					}
				}
			}
			// End:0x7EE
			if(bHoldMenuButton)
			{
				MenuRepeatLast = GetLevel().TimeSecondsAlways;
			}
		}
	}
	return false;
	return;
}
