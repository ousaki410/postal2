Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.GetStatus.ReceivedText'
event ReceivedText()
{
	local @NULL Addr;

	ValidateServer();
	In = Text;
	J0x11:

	bOk = GetNextValue(In, Out, Value);
	In = Out;
	// End:0x117
	if(__NFUN_122__(__NFUN_128__(Value, 7), "player_"))
	{
		ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 7))));
		PlayerEntry = Server.PlayerList.FindID(int(ID));
		// End:0xC3
		if(__NFUN_114__(PlayerEntry, none))
		{
			PlayerEntry = UBrowserPlayerList(Server.PlayerList.Append(Class'UBrowser.UBrowserPlayerList'));
		}
		PlayerEntry.PlayerID = int(ID);
		bOk = GetNextValue(In, Out, Value);
		In = Out;
		PlayerEntry.PlayerName = Value;		
	}
	else
	{
		// End:0x1AE
		if(__NFUN_122__(__NFUN_128__(Value, 6), "frags_"))
		{
			ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 6))));
			bOk = GetNextValue(In, Out, Value);
			In = Out;
			PlayerEntry = Server.PlayerList.FindID(int(ID));
			PlayerEntry.PlayerFrags = int(Value);			
		}
		else
		{
			// End:0x250
			if(__NFUN_122__(__NFUN_128__(Value, 5), "ping_"))
			{
				ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 5))));
				bOk = GetNextValue(In, Out, Value);
				In = Out;
				PlayerEntry = Server.PlayerList.FindID(int(ID));
				PlayerEntry.PlayerPing = int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 1)));				
			}
			else
			{
				// End:0x2EA
				if(__NFUN_122__(__NFUN_128__(Value, 5), "team_"))
				{
					ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 5))));
					bOk = GetNextValue(In, Out, Value);
					In = Out;
					PlayerEntry = Server.PlayerList.FindID(int(ID));
					PlayerEntry.PlayerTeam = LocalizeTeam(Value);					
				}
				else
				{
					// End:0x383
					if(__NFUN_122__(__NFUN_128__(Value, 10), "character_"))
					{
						ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 10))));
						bOk = GetNextValue(In, Out, Value);
						In = Out;
						PlayerEntry = Server.PlayerList.FindID(int(ID));
						PlayerEntry.PlayerCharacter = Value;						
					}
					else
					{
						// End:0x41B
						if(__NFUN_122__(__NFUN_128__(Value, 9), "ngsecret_"))
						{
							ID = byte(int(__NFUN_234__(Value, __NFUN_147__(__NFUN_125__(Value), 9))));
							bOk = GetNextValue(In, Out, Value);
							In = Out;
							PlayerEntry = Server.PlayerList.FindID(int(ID));
							PlayerEntry.PlayerStats = Value;							
						}
						else
						{
							// End:0x441
							if(__NFUN_122__(Value, "final"))
							{
								Server.StatusDone(true);
								return;								
							}
							else
							{
								// End:0x483
								if(__NFUN_124__(Value, "gamever"))
								{
									bOk = GetNextValue(In, Out, Value);
									AddRule(GameVersionText, Value);									
								}
								else
								{
									// End:0x4C7
									if(__NFUN_124__(Value, "minnetver"))
									{
										bOk = GetNextValue(In, Out, Value);
										AddRule(MinNetVersionText, Value);										
									}
									else
									{
										// End:0x50A
										if(__NFUN_124__(Value, "gametype"))
										{
											bOk = GetNextValue(In, Out, Value);
											AddRule(GameTypeText, Value);											
										}
										else
										{
											// End:0x54E
											if(__NFUN_124__(Value, "timelimit"))
											{
												bOk = GetNextValue(In, Out, Value);
												AddRule(TimeLimitText, Value);												
											}
											else
											{
												// End:0x592
												if(__NFUN_124__(Value, "goalscore"))
												{
													bOk = GetNextValue(In, Out, Value);
													AddRule(FragLimitText, Value);													
												}
												else
												{
													// End:0x5E2
													if(__NFUN_124__(Value, "MultiplayerBots"))
													{
														bOk = GetNextValue(In, Out, Value);
														AddRule(MultiplayerBotsText, LocalizeBoolValue(Value));														
													}
													else
													{
														// End:0x626
														if(__NFUN_124__(Value, "AdminName"))
														{
															bOk = GetNextValue(In, Out, Value);
															AddRule(AdminNameText, Value);															
														}
														else
														{
															// End:0x66B
															if(__NFUN_124__(Value, "AdminEMail"))
															{
																bOk = GetNextValue(In, Out, Value);
																AddRule(AdminEmailText, Value);																
															}
															else
															{
																// End:0x6B8
																if(__NFUN_124__(Value, "WantWorldLog"))
																{
																	bOk = GetNextValue(In, Out, Value);
																	AddRule(WorldLogText, LocalizeBoolValue(Value));																	
																}
																else
																{
																	// End:0x71E
																	if(__NFUN_124__(Value, "WorldLog"))
																	{
																		bOk = GetNextValue(In, Out, Value);
																		// End:0x70B
																		if(__NFUN_124__(Value, "True"))
																		{
																			AddRule(WorldLogWorkingText, WorldLogWorkingTrue);																			
																		}
																		else
																		{
																			AddRule(WorldLogWorkingText, WorldLogWorkingFalse);
																		}																		
																	}
																	else
																	{
																		// End:0x761
																		if(__NFUN_124__(Value, "mutators"))
																		{
																			bOk = GetNextValue(In, Out, Value);
																			AddRule(MutatorsText, Value);																			
																		}
																		else
																		{
																			// End:0x7CD
																			if(__NFUN_124__(Value, "minplayers"))
																			{
																				bOk = GetNextValue(In, Out, Value);
																				// End:0x7B3
																				if(__NFUN_122__(Value, "0"))
																				{
																					AddRule(MultiplayerBotsText, FalseString);																					
																				}
																				else
																				{
																					AddRule(MinPlayersText, __NFUN_168__(Value, PlayersText));
																				}																				
																			}
																			else
																			{
																				// End:0x81A
																				if(__NFUN_124__(Value, "changelevels"))
																				{
																					bOk = GetNextValue(In, Out, Value);
																					AddRule(ChangeLevelsText, LocalizeBoolValue(Value));																					
																				}
																				else
																				{
																					// End:0x85D
																					if(__NFUN_124__(Value, "botskill"))
																					{
																						bOk = GetNextValue(In, Out, Value);
																						AddRule(BotSkillText, Value);																						
																					}
																					else
																					{
																						// End:0x8A0
																						if(__NFUN_124__(Value, "maxteams"))
																						{
																							bOk = GetNextValue(In, Out, Value);
																							AddRule(MaxTeamsText, Value);																							
																						}
																						else
																						{
																							// End:0x8ED
																							if(__NFUN_124__(Value, "balanceteams"))
																							{
																								bOk = GetNextValue(In, Out, Value);
																								AddRule(BalanceTeamsText, LocalizeBoolValue(Value));																								
																							}
																							else
																							{
																								// End:0x941
																								if(__NFUN_124__(Value, "playersbalanceteams"))
																								{
																									bOk = GetNextValue(In, Out, Value);
																									AddRule(PlayersBalanceTeamsText, LocalizeBoolValue(Value));																									
																								}
																								else
																								{
																									// End:0x988
																									if(__NFUN_124__(Value, "friendlyfire"))
																									{
																										bOk = GetNextValue(In, Out, Value);
																										AddRule(FriendlyFireText, Value);																										
																									}
																									else
																									{
																										// End:0x9CC
																										if(__NFUN_124__(Value, "gamestyle"))
																										{
																											bOk = GetNextValue(In, Out, Value);
																											AddRule(GameModeText, Value);																											
																										}
																										else
																										{
																											// End:0xA01
																											if(__NFUN_124__(Value, "tournament"))
																											{
																												bOk = GetNextValue(In, Out, Value);																												
																											}
																											else
																											{
																												// End:0xA65
																												if(__NFUN_124__(Value, "listenserver"))
																												{
																													bOk = GetNextValue(In, Out, Value);
																													// End:0xA52
																													if(bool(Value))
																													{
																														AddRule(ServerModeText, NonDedicatedText);																														
																													}
																													else
																													{
																														AddRule(ServerModeText, DedicatedText);
																													}																													
																												}
																												else
																												{
																													// End:0xAB5
																													if(__NFUN_124__(Value, "password"))
																													{
																														bOk = GetNextValue(In, Out, Value);
																														// End:0xAB5
																														if(bool(Value))
																														{
																															AddRule(PasswordText, LocalizeBoolValue(Value));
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
								}
							}
						}
					}
				}
			}
		}
	}
	// End:0x11
	if(!(__NFUN_129__(bOk)))
		goto J0x11;
	return;
}
