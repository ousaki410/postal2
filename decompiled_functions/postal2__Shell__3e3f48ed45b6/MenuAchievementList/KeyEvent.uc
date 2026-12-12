Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x47
	if(__NFUN_154__(int(Action), int(3)))
	{
		switch(Key)
		{
			// End:0x24
			case 27:
				GoBack();
				return true;
			// End:0x33
			case 236:
				ScrollBy(30);
				return true;
			// End:0x44
			case 237:
				ScrollBy(__NFUN_143__(30));
				return true;
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		// End:0x93
		if(__NFUN_132__(__NFUN_154__(int(Action), int(1)), __NFUN_154__(int(Action), int(2))))
		{
			switch(Key)
			{
				// End:0x7F
				case 38:
					ScrollBy(30);
					return true;
				// End:0x90
				case 40:
					ScrollBy(__NFUN_143__(30));
					return true;
				// End:0xFFFF
				default:
					break;
				}
		}
		else
		{
			// End:0x160
			if(__NFUN_132__(__NFUN_154__(int(Action), int(1)), __NFUN_154__(int(Action), int(2))))
			{
				// End:0x108
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuUpButton")), "1"))
				{
					ScrollBy(__NFUN_144__(4, 30));
					return true;
				}
				// End:0x160
				if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(Key)), "MenuDownButton")), "1"))
				{
					ScrollBy(__NFUN_144__(-4, 30));
					return true;
				}
			}
			super.KeyEvent(Key, Action, Delta);
			return false;
			return;
		}
	}
}
