Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsoleExt.Typing.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x2DD
	if(__NFUN_154__(int(Key), int(13)))
	{
		// End:0x2D2
		if(__NFUN_123__(TypedStr, ""))
		{
			History[HistoryTop] = TypedStr;
			HistoryTop = int(__NFUN_173__(float(__NFUN_146__(HistoryTop, 1)), float(16)));
			// End:0x7D
			if(__NFUN_132__(__NFUN_154__(HistoryBot, -1), __NFUN_154__(HistoryBot, HistoryTop)))
			{
				HistoryBot = int(__NFUN_173__(float(__NFUN_146__(HistoryBot, 1)), float(16)));
			}
			HistoryCur = HistoryTop;
			tstr = __NFUN_235__(__NFUN_128__(TypedStr, __NFUN_125__("SAY")));
			// End:0x14E
			if(__NFUN_122__(tstr, "SAY"))
			{
				tstr = __NFUN_127__(TypedStr, __NFUN_125__("SAY"), __NFUN_125__(TypedStr));
				// End:0x14B
				if(__NFUN_122__(tstr, " "))
				{
					fplayer = FPSPlayer(Master.BaseMenu.ViewportOwner.Actor);
					// End:0x14B
					if(__NFUN_119__(fplayer, none))
					{
						// End:0x12B
						if(__NFUN_122__(fplayer.DefEmptySay, ""))
						{
							bSendNothing = true;							
						}
						else
						{
							TypedStr = __NFUN_112__(__NFUN_112__("SAY", " "), fplayer.DefEmptySay);
						}
					}
				}				
			}
			else
			{
				tstr = __NFUN_235__(__NFUN_128__(TypedStr, __NFUN_125__("TEAMSAY")));
				// End:0x270
				if(__NFUN_122__(tstr, "TEAMSAY"))
				{
					tstr = __NFUN_127__(TypedStr, __NFUN_125__("TEAMSAY"), __NFUN_125__(TypedStr));
					// End:0x221
					if(__NFUN_122__(tstr, " "))
					{
						fplayer = FPSPlayer(Master.BaseMenu.ViewportOwner.Actor);
						// End:0x221
						if(__NFUN_119__(fplayer, none))
						{
							// End:0x1FD
							if(__NFUN_122__(fplayer.DefEmptyTeamSay, ""))
							{
								bSendNothing = true;								
							}
							else
							{
								TypedStr = __NFUN_112__(__NFUN_112__("TEAMSAY", " "), fplayer.DefEmptyTeamSay);
							}
						}
					}
					// End:0x270
					if(__NFUN_129__(bSendNothing))
					{
						tstr = __NFUN_127__(TypedStr, __NFUN_125__("TEAMSAY"), __NFUN_125__(TypedStr));
						TypedStr = __NFUN_112__(__NFUN_112__("TEAMSAY", " (-*Team..)"), tstr);
					}
				}
			}
			temp = TypedStr;
			TypedStr = "";
			// End:0x2C5
			if(__NFUN_130__(__NFUN_129__(bSendNothing), __NFUN_129__(ConsoleCommand(temp))))
			{
				Message(Localize("Errors", "Exec", "Core"), 6.0000000);
			}
			Message("", 6.0000000);
		}
		TypingClose();
		return true;		
	}
	else
	{
		return super.KeyEvent(Key, Action, Delta);
	}
	return;
}
