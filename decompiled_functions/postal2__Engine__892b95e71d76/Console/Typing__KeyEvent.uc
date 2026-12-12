Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Console.Typing.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x11
	if(__NFUN_129__(bGotKeyBindings))
	{
		UpdateKeyBinding();
	}
	// End:0x29
	if(__NFUN_154__(int(Action), int(1)))
	{
		bIgnoreKeys = false;
	}
	// End:0x7D
	if(__NFUN_154__(int(Key), int(TypingKey)))
	{
		// End:0x57
		if(__NFUN_154__(int(Action), int(1)))
		{
			bTypingKey = true;			
		}
		else
		{
			// End:0x78
			if(__NFUN_130__(__NFUN_154__(int(Action), int(3)), bTypingKey))
			{
				TypingClose();
			}
		}
		return true;		
	}
	else
	{
		// End:0xCA
		if(__NFUN_154__(int(Key), int(27)))
		{
			// End:0xC5
			if(__NFUN_154__(int(Action), int(3)))
			{
				// End:0xBF
				if(__NFUN_123__(TypedStr, ""))
				{
					TypedStr = "";
					HistoryCur = HistoryTop;					
				}
				else
				{
					TypingClose();
				}
			}
			return true;			
		}
		else
		{
			// End:0xDF
			if(__NFUN_155__(int(Action), int(1)))
			{
				return false;				
			}
			else
			{
				// End:0x1C7
				if(__NFUN_154__(int(Key), int(13)))
				{
					// End:0x1BC
					if(__NFUN_123__(TypedStr, ""))
					{
						History[HistoryTop] = TypedStr;
						HistoryTop = int(__NFUN_173__(float(__NFUN_146__(HistoryTop, 1)), float(16)));
						// End:0x15C
						if(__NFUN_132__(__NFUN_154__(HistoryBot, -1), __NFUN_154__(HistoryBot, HistoryTop)))
						{
							HistoryBot = int(__NFUN_173__(float(__NFUN_146__(HistoryBot, 1)), float(16)));
						}
						HistoryCur = HistoryTop;
						temp = TypedStr;
						TypedStr = "";
						// End:0x1AF
						if(__NFUN_129__(ConsoleCommand(temp)))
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
					// End:0x232
					if(__NFUN_154__(int(Key), int(38)))
					{
						// End:0x22D
						if(__NFUN_153__(HistoryBot, 0))
						{
							// End:0x1FF
							if(__NFUN_154__(HistoryCur, HistoryBot))
							{
								HistoryCur = HistoryTop;								
							}
							else
							{
								__NFUN_166__(HistoryCur);
								// End:0x21C
								if(__NFUN_150__(HistoryCur, 0))
								{
									HistoryCur = __NFUN_147__(16, 1);
								}
							}
							TypedStr = History[HistoryCur];
						}
						return true;						
					}
					else
					{
						// End:0x296
						if(__NFUN_154__(int(Key), int(40)))
						{
							// End:0x293
							if(__NFUN_153__(HistoryBot, 0))
							{
								// End:0x26A
								if(__NFUN_154__(HistoryCur, HistoryTop))
								{
									HistoryCur = HistoryBot;									
								}
								else
								{
									HistoryCur = int(__NFUN_173__(float(__NFUN_146__(HistoryCur, 1)), float(16)));
								}
								TypedStr = History[HistoryCur];
							}							
						}
						else
						{
							// End:0x2DE
							if(__NFUN_132__(__NFUN_154__(int(Key), int(8)), __NFUN_154__(int(Key), int(37))))
							{
								// End:0x2DC
								if(__NFUN_151__(__NFUN_125__(TypedStr), 0))
								{
									TypedStr = __NFUN_128__(TypedStr, __NFUN_147__(__NFUN_125__(TypedStr), 1));
								}
								return true;
							}
						}
					}
				}
			}
		}
	}
	return true;
	return;
}
