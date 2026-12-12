Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x139
	if(__NFUN_154__(int(Action), int(3)))
	{
		switch(Key)
		{
			// End:0x136
			case 27:
				// End:0x27
				if(bDisabled)
				{
					return true;
				}
				// End:0x12B
				if(__NFUN_119__(GetGameSingle(), none))
				{
					// End:0x71
					if(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), __NFUN_132__(GetGameSingle().IsPreGame(), GetGameSingle().IsFinishedDayMap())))
					{
						bBlockESC = true;
					}
					// End:0x9B
					if(__NFUN_119__(P2Player(ViewportOwner.Actor).CurrentScreen, none))
					{
						bBlockESC = true;
					}
					// End:0xBD
					if(DudePlayer(ViewportOwner.Actor).InventoryMenuVisible())
					{
						return false;
					}
					SM = ViewportOwner.Actor.GetCurrentSceneManager();
					// End:0x102
					if(__NFUN_130__(__NFUN_119__(SM, none), SM.bForbidPausing))
					{
						bBlockESC = true;
					}
					// End:0x126
					if(__NFUN_129__(bBlockESC))
					{
						// End:0x120
						if(__NFUN_129__(IsGameMenu()))
						{
							bMainMenuShownViaESC = true;
						}
						ShowMenu();
					}
					return true;					
				}
				else
				{
					ShowMenu();
					return true;
				}
				// End:0x139
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		return super(UWindowRootWindow).KeyEvent(Key, Action, Delta);
		return;
	}
}
