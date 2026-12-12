Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSConsoleExt.ConsoleVisible.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x11
	if(__NFUN_129__(bGotKeyBindings))
	{
		UpdateKeyBinding();
	}
	// End:0x54
	if(__NFUN_154__(int(Key), int(17)))
	{
		// End:0x3C
		if(__NFUN_154__(int(Action), int(1)))
		{
			bCtrl = true;			
		}
		else
		{
			// End:0x54
			if(__NFUN_154__(int(Action), int(3)))
			{
				bCtrl = false;
			}
		}
	}
	// End:0x6C
	if(__NFUN_154__(int(Action), int(1)))
	{
		bIgnoreKeys = false;
	}
	// End:0xC0
	if(__NFUN_154__(int(Key), int(ConsoleKey)))
	{
		// End:0x9A
		if(__NFUN_154__(int(Action), int(1)))
		{
			bConsoleKey = true;			
		}
		else
		{
			// End:0xBB
			if(__NFUN_130__(__NFUN_154__(int(Action), int(3)), bConsoleKey))
			{
				ConsoleClose();
			}
		}
		return true;		
	}
	else
	{
		// End:0x10F
		if(__NFUN_154__(int(Key), int(27)))
		{
			// End:0x10A
			if(__NFUN_154__(int(Action), int(3)))
			{
				// End:0x102
				if(__NFUN_123__(TypedStr, ""))
				{
					TypedStr = "";
					HistoryCur = HistoryTop;					
				}
				else
				{
					ConsoleClose();
					return true;
				}
			}
			return true;			
		}
		else
		{
			// End:0x124
			if(__NFUN_155__(int(Action), int(1)))
			{
				return true;				
			}
			else
			{
				// End:0x206
				if(__NFUN_154__(int(Key), int(13)))
				{
					// End:0x201
					if(__NFUN_123__(TypedStr, ""))
					{
						History[HistoryTop] = TypedStr;
						HistoryTop = int(__NFUN_173__(float(__NFUN_146__(HistoryTop, 1)), float(16)));
						// End:0x1A1
						if(__NFUN_132__(__NFUN_154__(HistoryBot, -1), __NFUN_154__(HistoryBot, HistoryTop)))
						{
							HistoryBot = int(__NFUN_173__(float(__NFUN_146__(HistoryBot, 1)), float(16)));
						}
						HistoryCur = HistoryTop;
						temp = TypedStr;
						TypedStr = "";
						// End:0x1F4
						if(__NFUN_129__(ConsoleCommand(temp)))
						{
							Message(Localize("Errors", "Exec", "Core"), 6.0000000);
						}
						Message("", 6.0000000);
					}
					return true;					
				}
				else
				{
					// End:0x271
					if(__NFUN_154__(int(Key), int(38)))
					{
						// End:0x26C
						if(__NFUN_153__(HistoryBot, 0))
						{
							// End:0x23E
							if(__NFUN_154__(HistoryCur, HistoryBot))
							{
								HistoryCur = HistoryTop;								
							}
							else
							{
								__NFUN_166__(HistoryCur);
								// End:0x25B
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
						// End:0x2D5
						if(__NFUN_154__(int(Key), int(40)))
						{
							// End:0x2D2
							if(__NFUN_153__(HistoryBot, 0))
							{
								// End:0x2A9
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
							// End:0x320
							if(__NFUN_132__(__NFUN_154__(int(Key), int(8)), __NFUN_154__(int(Key), int(37))))
							{
								// End:0x31B
								if(__NFUN_151__(__NFUN_125__(TypedStr), 0))
								{
									TypedStr = __NFUN_128__(TypedStr, __NFUN_147__(__NFUN_125__(TypedStr), 1));
								}
								return true;								
							}
							else
							{
								// End:0x395
								if(__NFUN_132__(__NFUN_154__(int(Key), int(33)), __NFUN_154__(int(Key), int(236))))
								{
									// End:0x390
									if(__NFUN_150__(SBPos, __NFUN_147__(Scrollback.Length, 1)))
									{
										// End:0x36A
										if(bCtrl)
										{
											__NFUN_161__(SBPos, 5);											
										}
										else
										{
											__NFUN_165__(SBPos);
										}
										// End:0x390
										if(__NFUN_153__(SBPos, Scrollback.Length))
										{
											SBPos = __NFUN_147__(Scrollback.Length, 1);
										}
									}
									return true;									
								}
								else
								{
									// End:0x3F0
									if(__NFUN_132__(__NFUN_154__(int(Key), int(34)), __NFUN_154__(int(Key), int(237))))
									{
										// End:0x3F0
										if(__NFUN_151__(SBPos, 0))
										{
											// End:0x3D7
											if(bCtrl)
											{
												__NFUN_162__(SBPos, 5);												
											}
											else
											{
												__NFUN_166__(SBPos);
											}
											// End:0x3F0
											if(__NFUN_150__(SBPos, 0))
											{
												SBPos = 0;
											}
										}
									}
								}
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
