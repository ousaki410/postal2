Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x19C
	if(bMenuVisible)
	{
		// End:0x34
		if(__NFUN_130__(__NFUN_154__(int(Key), int(27)), __NFUN_154__(int(Action), int(3))))
		{
			HideMenu();			
		}
		else
		{
			// End:0x92
			if(__NFUN_130__(__NFUN_154__(int(Action), int(4)), __NFUN_132__(__NFUN_154__(int(Key), int(228)), __NFUN_154__(int(Key), int(229)))))
			{
				UWindowRootWindow(Master.BaseMenu).bUsingJoystick = false;
				bUpdateMouseSelection = true;				
			}
			else
			{
				// End:0xBD
				if(__NFUN_130__(__NFUN_154__(int(Key), int(1)), __NFUN_154__(int(Action), int(3))))
				{
					MouseClick();					
				}
				else
				{
					// End:0xED
					if(__NFUN_130__(__NFUN_154__(int(Key), int(236)), __NFUN_154__(int(Action), int(3))))
					{
						MouseWheel(-1);						
					}
					else
					{
						// End:0x119
						if(__NFUN_130__(__NFUN_154__(int(Key), int(237)), __NFUN_154__(int(Action), int(3))))
						{
							MouseWheel(1);							
						}
						else
						{
							// End:0x182
							if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Action), int(1)), __NFUN_122__(PlayerOwner.ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "InventoryMenu")), "1")), __NFUN_150__(int(Key), int(200))))
							{
								HideMenu();								
							}
							else
							{
								HandleJoystick(Key, Action, Delta);
							}
						}
					}
				}
			}
		}
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
