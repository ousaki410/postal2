Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWGameState.GetPlayerRanking'
function GetPlayerRanking()
{
	local string ReturnValue;

	// End:0x20
	if(__NFUN_114__(AWGameSP(Level.Game), none))
	{
		return super.GetPlayerRanking();
	}
	// End:0x43
	if(__NFUN_177__(float(ChainsawKills), __NFUN_171__(float(PeopleKilled), 0.5000000)))
	{
		return ChainsawRanking;		
	}
	else
	{
		// End:0x7A
		if(__NFUN_130__(__NFUN_151__(LimbsHacked, LimbCutMin), __NFUN_151__(LimbsHacked, __NFUN_144__(__NFUN_146__(ZombiesKilledOverall, PeopleKilled), LimbCutRatio))))
		{
			return GhoulRanking;			
		}
		else
		{
			// End:0x92
			if(__NFUN_151__(ZombiesKilledOverall, PeopleKilled))
			{
				return ZombieRanking;				
			}
			else
			{
				// End:0xB5
				if(__NFUN_177__(float(BaseballHeads), __NFUN_171__(float(PeopleKilled), 0.5000000)))
				{
					return BaseballRanking;					
				}
				else
				{
					// End:0xDC
					if(__NFUN_177__(float(ShotgunHeadShot), __NFUN_171__(float(__NFUN_146__(ZombiesKilledOverall, PeopleKilled)), 0.5000000)))
					{
						return ShotgunRanking;
					}
				}
			}
		}
	}
	// End:0xFF
	if(__NFUN_177__(float(RifleHeadShot), __NFUN_171__(float(PeopleKilled), 0.5000000)))
	{
		return RifleKillerRanking;		
	}
	else
	{
		// End:0x122
		if(__NFUN_177__(float(PeopleRoasted), __NFUN_171__(float(PeopleKilled), 0.5000000)))
		{
			return FireKillerRanking;			
		}
		else
		{
			// End:0x13A
			if(__NFUN_151__(LostSledgeInCow, SledgesLostMax))
			{
				return CowSledgeRanking;				
			}
			else
			{
				// End:0x16E
				if(__NFUN_130__(__NFUN_177__(__NFUN_171__(float(PeeTotal), 0.1000000), float(PeopleKilled)), __NFUN_153__(PeopleKilled, Killed3)))
				{
					return PeeRanking;					
				}
				else
				{
					// End:0x19E
					if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(__NFUN_146__(PeopleKilled, CatsKilled), ElephantsKilled), DogsKilled), ZombiesKilledOverall), 0))
					{
						return Killed0Ranking;						
					}
					else
					{
						// End:0x1B6
						if(__NFUN_152__(PeopleKilled, Killed1))
						{
							return Killed1Ranking;							
						}
						else
						{
							// End:0x1CE
							if(__NFUN_152__(PeopleKilled, Killed2))
							{
								return Killed2Ranking;								
							}
							else
							{
								// End:0x1E6
								if(__NFUN_152__(PeopleKilled, Killed3))
								{
									return Killed3Ranking;									
								}
								else
								{
									// End:0x1FE
									if(__NFUN_152__(PeopleKilled, Killed4))
									{
										return Killed4Ranking;										
									}
									else
									{
										// End:0x216
										if(__NFUN_152__(PeopleKilled, Killed5))
										{
											return Killed5Ranking;											
										}
										else
										{
											// End:0x22E
											if(__NFUN_152__(PeopleKilled, Killed6))
											{
												return Killed6Ranking;												
											}
											else
											{
												// End:0x246
												if(__NFUN_152__(PeopleKilled, Killed7))
												{
													return Killed7Ranking;													
												}
												else
												{
													// End:0x25E
													if(__NFUN_152__(PeopleKilled, Killed8))
													{
														return Killed8Ranking;														
													}
													else
													{
														// End:0x276
														if(__NFUN_152__(PeopleKilled, Killed9))
														{
															return Killed9Ranking;															
														}
														else
														{
															// End:0x28E
															if(__NFUN_152__(PeopleKilled, Killed10))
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
	return "ERROR! No ranking specified. Contact a Dev.";
	return;
}
