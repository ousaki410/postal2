Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.DiffChanged'
function DiffChanged()
{
	local string diffname;

	PSG = GetGameSingle();
	diffname = DifficultyCombo.GetValue();
	// End:0x54
	if(__NFUN_122__(diffname, PSG.DifficultyNames[0]))
	{
		val = 0;
		diffnum = 0;
		bLieberMode = true;		
	}
	else
	{
		// End:0x7F
		if(__NFUN_122__(diffname, PSG.DifficultyNames[1]))
		{
			val = 1;
			diffnum = 1;			
		}
		else
		{
			// End:0xAD
			if(__NFUN_122__(diffname, PSG.DifficultyNames[2]))
			{
				val = 2;
				diffnum = 2;				
			}
			else
			{
				// End:0xDB
				if(__NFUN_122__(diffname, PSG.DifficultyNames[3]))
				{
					val = 3;
					diffnum = 3;					
				}
				else
				{
					// End:0x109
					if(__NFUN_122__(diffname, PSG.DifficultyNames[4]))
					{
						val = 4;
						diffnum = 4;						
					}
					else
					{
						// End:0x137
						if(__NFUN_122__(diffname, PSG.DifficultyNames[5]))
						{
							val = 5;
							diffnum = 5;							
						}
						else
						{
							// End:0x165
							if(__NFUN_122__(diffname, PSG.DifficultyNames[6]))
							{
								val = 6;
								diffnum = 6;								
							}
							else
							{
								// End:0x193
								if(__NFUN_122__(diffname, PSG.DifficultyNames[7]))
								{
									val = 7;
									diffnum = 7;									
								}
								else
								{
									// End:0x1C1
									if(__NFUN_122__(diffname, PSG.DifficultyNames[8]))
									{
										val = 8;
										diffnum = 8;										
									}
									else
									{
										// End:0x1EF
										if(__NFUN_122__(diffname, PSG.DifficultyNames[9]))
										{
											val = 9;
											diffnum = 9;											
										}
										else
										{
											// End:0x225
											if(__NFUN_122__(diffname, PSG.DifficultyNames[10]))
											{
												val = 10;
												diffnum = 10;
												bHestonMode = true;												
											}
											else
											{
												// End:0x25B
												if(__NFUN_122__(diffname, PSG.DifficultyNames[11]))
												{
													val = 10;
													diffnum = 11;
													bInsaneoMode = true;													
												}
												else
												{
													// End:0x299
													if(__NFUN_122__(diffname, PSG.DifficultyNames[12]))
													{
														val = 10;
														diffnum = 12;
														bTheyHateMeMode = true;
														bTheyHateMeWarning = true;														
													}
													else
													{
														// End:0x2E7
														if(__NFUN_122__(diffname, PSG.DifficultyNames[13]))
														{
															val = 10;
															diffnum = 13;
															bHestonMode = true;
															bTheyHateMeMode = true;
															bExpertMode = true;
															bPOSTALWarning = true;															
														}
														else
														{
															// End:0x335
															if(__NFUN_122__(diffname, PSG.DifficultyNames[14]))
															{
																val = 10;
																diffnum = 14;
																bInsaneoMode = true;
																bTheyHateMeMode = true;
																bExpertMode = true;
																bPOSTALWarning = true;																
															}
															else
															{
																// End:0x393
																if(__NFUN_122__(diffname, PSG.DifficultyNames[15]))
																{
																	val = 15;
																	diffnum = 15;
																	bVeteranMode = true;
																	bMasochistMode = true;
																	bLudicrousMode = true;
																	bTheyHateMeMode = true;
																	bExpertMode = true;
																	bLudicrousWarning = true;																	
																}
																else
																{
																	val = 5;
																	diffnum = 5;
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
					}
				}
			}
		}
	}
	GameClass = Class<P2GameInfoSingle>(BotmatchParent.GameClass);
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficulty"), string(val)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(diffnum)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLieberMode"), string(bLieberMode)));
	PSG.TheGameState.bLieberMode = bLieberMode;
	GameClass.default.bLieberMode = bLieberMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHestonMode"), string(bHestonMode)));
	PSG.TheGameState.bHestonMode = bHestonMode;
	GameClass.default.bHestonMode = bHestonMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(bTheyHateMeMode)));
	PSG.TheGameState.bTheyHateMeMode = bTheyHateMeMode;
	GameClass.default.bTheyHateMeMode = bTheyHateMeMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bInsaneoMode"), string(bInsaneoMode)));
	PSG.TheGameState.bInsaneoMode = bInsaneoMode;
	GameClass.default.bInsaneoMode = bInsaneoMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bExpertMode"), string(bExpertMode)));
	PSG.TheGameState.bExpertMode = bExpertMode;
	GameClass.default.bExpertMode = bExpertMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLudicrousMode"), string(bLudicrousMode)));
	PSG.TheGameState.bLudicrousMode = bLudicrousMode;
	GameClass.default.bLudicrousMode = bLudicrousMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bVeteranMode"), string(bVeteranMode)));
	PSG.TheGameState.bVeteranMode = bVeteranMode;
	GameClass.default.bVeteranMode = bVeteranMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMasochistMode"), string(bMasochistMode)));
	PSG.TheGameState.bMasochistMode = bMasochistMode;
	GameClass.default.bMasochistMode = bMasochistMode;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMeeleMode"), "false"));
	PSG.TheGameState.bMeeleMode = false;
	GameClass.default.bMeeleMode = false;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHardLieberMode"), "false"));
	PSG.TheGameState.bHardLieberMode = false;
	GameClass.default.bHardLieberMode = false;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bNukeMode"), "false"));
	PSG.TheGameState.bNukeMode = false;
	GameClass.default.bNukeMode = false;
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bCustomMode"), "false"));
	PSG.TheGameState.bCustomMode = false;
	GameClass.default.bCustomMode = false;
	GameClass.StaticSaveConfig();
	PSG.GameDifficulty = float(val);
	// End:0xA4D
	if(__NFUN_119__(PSG.TheGameState, none))
	{
		PSG.TheGameState.GameDifficulty = val;
	}
	// End:0xA9A
	if(__NFUN_119__(EnhancedCheck, none))
	{
		// End:0xA89
		if(__NFUN_153__(diffnum, 13))
		{
			EnhancedCheck.bDisabled = true;
			EnhancedCheck.bChecked = false;			
		}
		else
		{
			EnhancedCheck.bDisabled = false;
		}
	}
	return;
}
