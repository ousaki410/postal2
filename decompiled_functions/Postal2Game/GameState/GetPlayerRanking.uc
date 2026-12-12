Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.GetPlayerRanking'
function GetPlayerRanking()
{
	local string ReturnValue;

	// End:0x94
	if(__NFUN_129__(DidPlayerCheat()))
	{
		// End:0x3B
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bExpertMode, bLudicrousMode), bVeteranMode), bMasochistMode))
		{
			return LudicrousRanking;
		}
		// End:0x55
		if(__NFUN_130__(bExpertMode, bInsaneoMode))
		{
			return ImpossibleRanking;
		}
		// End:0x64
		if(bExpertMode)
		{
			return ExpertRanking;
		}
		// End:0x73
		if(bTheyHateMeMode)
		{
			return HateMeRanking;
		}
		// End:0x82
		if(bInsaneoMode)
		{
			return InsaneoRanking;
		}
		// End:0x91
		if(bHestonMode)
		{
			return HestonRanking;
		}		
	}
	else
	{
		// End:0xB8
		if(DidPlayerCheatCode())
		{
			// End:0xB2
			if(__NFUN_151__(CheatCodesUsed, 15))
			{
				return MegaCheaterRanking;				
			}
			else
			{
				return CheaterRanking;
			}
		}
		// End:0xDD
		if(__NFUN_132__(__NFUN_132__(bExpertMode, bInsaneoMode), bTheyHateMeMode))
		{
			return HardCheaterRanking;
		}
	}
	// End:0x100
	if(__NFUN_177__(float(ChainsawKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
	{
		return ChainsawRanking;		
	}
	else
	{
		// End:0x137
		if(__NFUN_130__(__NFUN_151__(LimbsHacked, LimbCutMin), __NFUN_151__(LimbsHacked, __NFUN_144__(__NFUN_146__(ZombiesKilledOverall, PeopleKilled), LimbCutRatio))))
		{
			return GhoulRanking;			
		}
		else
		{
			// End:0x15A
			if(__NFUN_177__(float(CopsKilled), __NFUN_171__(float(PeopleKilled), 0.7500000)))
			{
				return CopKillerRanking;				
			}
			else
			{
				// End:0x180
				if(__NFUN_151__(__NFUN_146__(__NFUN_146__(ElephantsKilled, DogsKilled), CatsKilled), PeopleKilled))
				{
					return AnimalKillerRanking;					
				}
				else
				{
					// End:0x198
					if(__NFUN_151__(ZombiesKilledOverall, PeopleKilled))
					{
						return ZombieRanking;						
					}
					else
					{
						// End:0x1BB
						if(__NFUN_177__(float(BaseballHeads), __NFUN_171__(float(PeopleKilled), 0.5000000)))
						{
							return BaseballRanking;							
						}
						else
						{
							// End:0x1E5
							if(__NFUN_177__(float(ShotgunHeadShot), __NFUN_171__(float(__NFUN_146__(ZombiesKilledOverall, PeopleKilled)), 0.5000000)))
							{
								return ShotgunRanking;								
							}
							else
							{
								// End:0x208
								if(__NFUN_177__(float(RifleHeadShot), __NFUN_171__(float(PeopleKilled), 0.5000000)))
								{
									return RifleKillerRanking;									
								}
								else
								{
									// End:0x22B
									if(__NFUN_177__(float(PeopleRoasted), __NFUN_171__(float(PeopleKilled), 0.5000000)))
									{
										return FireKillerRanking;										
									}
									else
									{
										// End:0x25C
										if(__NFUN_130__(__NFUN_177__(__NFUN_171__(float(PeeTotal), 0.1000000), float(PeopleKilled)), __NFUN_153__(PeopleKilled, 50)))
										{
											return PeeRanking;											
										}
										else
										{
											// End:0x271
											if(__NFUN_151__(CatsUsed, 80))
											{
												return CatSexRanking;												
											}
											else
											{
												// End:0x2A1
												if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(__NFUN_146__(PeopleKilled, CatsKilled), ElephantsKilled), DogsKilled), ZombiesKilledOverall), 0))
												{
													return Killed0Ranking;													
												}
												else
												{
													// End:0x2B6
													if(__NFUN_152__(PeopleKilled, 5))
													{
														return Killed1Ranking;														
													}
													else
													{
														// End:0x2CB
														if(__NFUN_152__(PeopleKilled, 50))
														{
															return Killed2Ranking;															
														}
														else
														{
															// End:0x2E0
															if(__NFUN_152__(PeopleKilled, 100))
															{
																return Killed3Ranking;																
															}
															else
															{
																// End:0x2F8
																if(__NFUN_152__(PeopleKilled, 300))
																{
																	return Killed4Ranking;																	
																}
																else
																{
																	// End:0x310
																	if(__NFUN_152__(PeopleKilled, 600))
																	{
																		return Killed5Ranking;																		
																	}
																	else
																	{
																		// End:0x328
																		if(__NFUN_152__(PeopleKilled, 800))
																		{
																			return Killed6Ranking;																			
																		}
																		else
																		{
																			// End:0x340
																			if(__NFUN_152__(PeopleKilled, 1000))
																			{
																				return Killed7Ranking;																				
																			}
																			else
																			{
																				// End:0x358
																				if(__NFUN_152__(PeopleKilled, 1500))
																				{
																					return Killed8Ranking;																					
																				}
																				else
																				{
																					// End:0x370
																					if(__NFUN_152__(PeopleKilled, 2000))
																					{
																						return Killed9Ranking;																						
																					}
																					else
																					{
																						// End:0x388
																						if(__NFUN_152__(PeopleKilled, 4000))
																						{
																							return Killed10Ranking;																							
																						}
																						else
																						{
																							return Killed11Ranking;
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
						}
					}
				}
			}
		}
	}
	return "ERROR! No ranking specified. Contact a Dev.";
	return;
}
