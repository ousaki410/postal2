// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.DialogWipeHouseCashier.FillInLines

function FillInLines()
{
	super.FillInLines();
	Clear(lGreeting);
	AddTo(lGreeting, "PL-Dialog.TuesdayA.Cashier-WelcomeToTheWipeHouse", 1);
	Clear(lNumbers_Thatllbe);
	AddTo(lNumbers_Thatllbe, "PL-Dialog.TuesdayA.Cashier-ThatllBe", 1);
	Clear(lNumbers_Dollars);
	AddTo(lNumbers_Dollars, "PL-Dialog.TuesdayA.Cashier-Dollars", 1);
	AddTo(lNumbers_Dollars, "PL-Dialog.TuesdayA.Cashier-Bucks", 1);
	Clear(lWipeHouse_PriceHike1);
	AddTo(lWipeHouse_PriceHike1, "PL-Dialog.TuesdayA.Cashier-ShameAboutPriceHike", 1);
	Clear(lWipeHouse_PriceHike2);
	AddTo(lWipeHouse_PriceHike2, "PL-Dialog.TuesdayA.Cashier-AnotherPriceHike", 1);
	return;
}

// obj decompile PLPawns.DialogWipeHouseCashier.GetValidNumber

function GetValidNumber()
{
	local int Min;

	// End:0x27
	if(__NFUN_132__(__NFUN_154__(Max, 0), __NFUN_151__(Max, 900)))
	{
		Max = 900;
	}
	usenum = __NFUN_146__(Min, __NFUN_167__(__NFUN_146__(__NFUN_147__(Max, Min), 1)));
	// End:0x5A
	if(__NFUN_154__(usenum, 0))
	{
		usenum = 1;		
	}
	else
	{
		// End:0x69
		if(__NFUN_152__(usenum, 19))
		{			
		}
		else
		{
			// End:0x80
			if(__NFUN_150__(usenum, 30))
			{
				usenum = 20;				
			}
			else
			{
				// End:0x97
				if(__NFUN_150__(usenum, 40))
				{
					usenum = 30;					
				}
				else
				{
					// End:0xAE
					if(__NFUN_150__(usenum, 50))
					{
						usenum = 40;						
					}
					else
					{
						// End:0xC5
						if(__NFUN_150__(usenum, 60))
						{
							usenum = 50;							
						}
						else
						{
							// End:0xDC
							if(__NFUN_150__(usenum, 70))
							{
								usenum = 60;								
							}
							else
							{
								// End:0xF3
								if(__NFUN_150__(usenum, 80))
								{
									usenum = 70;									
								}
								else
								{
									// End:0x10A
									if(__NFUN_150__(usenum, 90))
									{
										usenum = 80;										
									}
									else
									{
										// End:0x121
										if(__NFUN_150__(usenum, 100))
										{
											usenum = 90;											
										}
										else
										{
											// End:0x138
											if(__NFUN_150__(usenum, 200))
											{
												usenum = 100;												
											}
											else
											{
												// End:0x152
												if(__NFUN_150__(usenum, 300))
												{
													usenum = 200;													
												}
												else
												{
													// End:0x16F
													if(__NFUN_150__(usenum, 400))
													{
														usenum = 300;														
													}
													else
													{
														// End:0x18C
														if(__NFUN_150__(usenum, 500))
														{
															usenum = 400;															
														}
														else
														{
															// End:0x1A9
															if(__NFUN_150__(usenum, 600))
															{
																usenum = 500;																
															}
															else
															{
																// End:0x1C6
																if(__NFUN_150__(usenum, 700))
																{
																	usenum = 600;																	
																}
																else
																{
																	// End:0x1E3
																	if(__NFUN_150__(usenum, 800))
																	{
																		usenum = 700;																		
																	}
																	else
																	{
																		// End:0x200
																		if(__NFUN_150__(usenum, 900))
																		{
																			usenum = 800;																			
																		}
																		else
																		{
																			usenum = 900;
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
	return usenum;
	return;
}
