Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.SetDiff'
function SetDiff()
{
	local string diffname;

	PSG = P2GameInfoSingle(GetPlayerOwner().Level.Game);
	diffname = DifficultyCombo.GetValue();
	// End:0x6B
	if(__NFUN_122__(diffname, PSG.DifficultyNames[0]))
	{
		val = 0;
		diffnum = 0;
		bLieberMode = true;		
	}
	else
	{
		// End:0x96
		if(__NFUN_122__(diffname, PSG.DifficultyNames[1]))
		{
			val = 1;
			diffnum = 1;			
		}
		else
		{
			// End:0xC4
			if(__NFUN_122__(diffname, PSG.DifficultyNames[2]))
			{
				val = 2;
				diffnum = 2;				
			}
			else
			{
				// End:0xF2
				if(__NFUN_122__(diffname, PSG.DifficultyNames[3]))
				{
					val = 3;
					diffnum = 3;					
				}
				else
				{
					// End:0x120
					if(__NFUN_122__(diffname, PSG.DifficultyNames[4]))
					{
						val = 4;
						diffnum = 4;						
					}
					else
					{
						// End:0x14E
						if(__NFUN_122__(diffname, PSG.DifficultyNames[5]))
						{
							val = 5;
							diffnum = 5;							
						}
						else
						{
							// End:0x17C
							if(__NFUN_122__(diffname, PSG.DifficultyNames[6]))
							{
								val = 6;
								diffnum = 6;								
							}
							else
							{
								// End:0x1AA
								if(__NFUN_122__(diffname, PSG.DifficultyNames[7]))
								{
									val = 7;
									diffnum = 7;									
								}
								else
								{
									// End:0x1D8
									if(__NFUN_122__(diffname, PSG.DifficultyNames[8]))
									{
										val = 8;
										diffnum = 8;										
									}
									else
									{
										// End:0x206
										if(__NFUN_122__(diffname, PSG.DifficultyNames[9]))
										{
											val = 9;
											diffnum = 9;											
										}
										else
										{
											// End:0x23C
											if(__NFUN_122__(diffname, PSG.DifficultyNames[10]))
											{
												val = 10;
												diffnum = 10;
												bHestonMode = true;												
											}
											else
											{
												// End:0x272
												if(__NFUN_122__(diffname, PSG.DifficultyNames[11]))
												{
													val = 10;
													diffnum = 11;
													bInsaneoMode = true;													
												}
												else
												{
													// End:0x2A8
													if(__NFUN_122__(diffname, PSG.DifficultyNames[12]))
													{
														val = 10;
														diffnum = 12;
														bTheyHateMeMode = true;														
													}
													else
													{
														// End:0x2EE
														if(__NFUN_122__(diffname, PSG.DifficultyNames[13]))
														{
															val = 10;
															diffnum = 13;
															bHestonMode = true;
															bTheyHateMeMode = true;
															bExpertMode = true;															
														}
														else
														{
															// End:0x334
															if(__NFUN_122__(diffname, PSG.DifficultyNames[14]))
															{
																val = 10;
																diffnum = 14;
																bInsaneoMode = true;
																bTheyHateMeMode = true;
																bExpertMode = true;																
															}
															else
															{
																// End:0x38A
																if(__NFUN_122__(diffname, PSG.DifficultyNames[15]))
																{
																	val = 15;
																	diffnum = 15;
																	bVeteranMode = true;
																	bMasochistMode = true;
																	bLudicrousMode = true;
																	bTheyHateMeMode = true;
																	bExpertMode = true;																	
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
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficulty"), string(val)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(diffnum)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLieberMode"), string(bLieberMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHestonMode"), string(bHestonMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(bTheyHateMeMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bInsaneoMode"), string(bInsaneoMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bExpertMode"), string(bExpertMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bVeteranMode"), string(bVeteranMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMasochistMode"), string(bMasochistMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLudicrousMode"), string(bLudicrousMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bCustomMode"), "false"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMeeleMode"), "false"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHardLieberMode"), "false"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bNukeMode"), "false"));
	PSG.GameDifficulty = float(val);
	// End:0x7C8
	if(__NFUN_119__(PSG.TheGameState, none))
	{
		PSG.TheGameState.GameDifficulty = val;
	}
	return;
}
