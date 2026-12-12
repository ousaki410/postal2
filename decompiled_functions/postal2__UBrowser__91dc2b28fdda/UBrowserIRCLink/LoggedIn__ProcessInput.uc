Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.LoggedIn.ProcessInput'
function ProcessInput()
{
	local string Line;

	global.ProcessInput(Line);
	Command = ParseDelimited(Line, " ", 2);
	// End:0x65
	if(__NFUN_122__(ParseDelimited(Line, " ", 1), "ERROR"))
	{
		SystemPage.SystemText(ChopLeft(ParseDelimited(Line, ":", 2, true)));		
	}
	else
	{
		// End:0xD0
		if(__NFUN_122__(Command, "JOIN"))
		{
			temp = ParseDelimited(Line, ":!", 2);
			// End:0xA3
			if(__NFUN_124__(temp, NickName))
			{
				temp = "";
			}
			SystemPage.JoinedChannel(Chop(ParseDelimited(Line, " ", 3)), temp);			
		}
		else
		{
			// End:0x13B
			if(__NFUN_122__(Command, "PART"))
			{
				temp = ParseDelimited(Line, ":!", 2);
				// End:0x10E
				if(__NFUN_124__(temp, NickName))
				{
					temp = "";
				}
				SystemPage.PartedChannel(Chop(ParseDelimited(Line, " ", 3)), temp);				
			}
			else
			{
				// End:0x184
				if(__NFUN_122__(Command, "NICK"))
				{
					SystemPage.ChangedNick(ParseDelimited(Line, ":!", 2), Chop(ParseDelimited(Line, " ", 3)));					
				}
				else
				{
					// End:0x1CE
					if(__NFUN_122__(Command, "QUIT"))
					{
						SystemPage.UserQuit(ParseDelimited(Line, ":!", 2), ChopLeft(ParseDelimited(Line, " ", 3, true)));						
					}
					else
					{
						// End:0x2EF
						if(__NFUN_122__(Command, "353"))
						{
							temp2 = ParseDelimited(Line, "#", 2);
							temp2 = ParseDelimited(temp2, " :", 1);
							temp = ParseDelimited(Line, ":", 3, true);
							J0x220:

							// End:0x2EC [Loop If]
							if(__NFUN_123__(temp, ""))
							{
								Temp3 = ParseDelimited(temp, " ", 1);
								SystemPage.UserInChannel(__NFUN_112__("#", temp2), RemoveNickPrefix(Temp3));
								// End:0x29D
								if(__NFUN_122__(__NFUN_128__(Temp3, 1), "@"))
								{
									SystemPage.ChangeOp(__NFUN_112__("#", temp2), RemoveNickPrefix(Temp3), true);									
								}
								else
								{
									// End:0x2D2
									if(__NFUN_122__(__NFUN_128__(Temp3, 1), "+"))
									{
										SystemPage.ChangeVoice(__NFUN_112__("#", temp2), RemoveNickPrefix(Temp3), true);
									}
								}
								temp = ParseDelimited(temp, " ", 2, true);
								// [Loop Continue]
								goto J0x220;
							}							
						}
						else
						{
							// End:0x301
							if(__NFUN_122__(Command, "333"))
							{								
							}
							else
							{
								// End:0x313
								if(__NFUN_122__(Command, "366"))
								{									
								}
								else
								{
									// End:0x325
									if(__NFUN_122__(Command, "331"))
									{										
									}
									else
									{
										// End:0x337
										if(__NFUN_122__(Command, "332"))
										{											
										}
										else
										{
											// End:0x349
											if(__NFUN_122__(Command, "341"))
											{												
											}
											else
											{
												// End:0x397
												if(__NFUN_122__(Command, "301"))
												{
													SystemPage.IsAway(Chop(ParseDelimited(Line, " ", 4)), ChopLeft(ParseDelimited(Line, ":", 3, true)));													
												}
												else
												{
													// End:0x4B2
													if(__NFUN_122__(Command, "NOTICE"))
													{
														temp = ParseDelimited(Line, ": ", 2);
														temp2 = ParseDelimited(Line, ":! ", 2);
														// End:0x489
														if(__NFUN_130__(__NFUN_155__(__NFUN_126__(temp, "!"), -1), __NFUN_154__(__NFUN_126__(temp2, "."), -1)))
														{
															temp = ChopLeft(ParseDelimited(Line, " ", 4, true));
															// End:0x46D
															if(__NFUN_130__(__NFUN_154__(__NFUN_237__(__NFUN_128__(temp, 1)), 1), __NFUN_154__(__NFUN_237__(__NFUN_234__(temp, 1)), 1)))
															{
																SystemPage.CTCP("", temp2, __NFUN_127__(temp, 1, __NFUN_147__(__NFUN_125__(temp), 2)));																
															}
															else
															{
																SystemPage.UserNotice(temp2, temp);
															}															
														}
														else
														{
															SystemPage.SystemText(ChopLeft(ParseDelimited(Line, " ", 4, true)));
														}														
													}
													else
													{
														// End:0x4E8
														if(__NFUN_155__(int(Command), 0))
														{
															SystemPage.SystemText(ChopLeft(ParseDelimited(Line, " ", 4, true)));															
														}
														else
														{
															// End:0x662
															if(__NFUN_122__(Command, "MODE"))
															{
																temp = Chop(ParseDelimited(Line, " ", 4));
																Temp3 = Chop(ParseDelimited(Line, " ", 3));
																i = 5;
																bAddModifier = true;
																J0x540:

																// End:0x623 [Loop If]
																if(__NFUN_123__(temp, ""))
																{
																	temp2 = __NFUN_128__(temp, 1);
																	// End:0x56F
																	if(__NFUN_122__(temp2, "+"))
																	{
																		bAddModifier = true;
																	}
																	// End:0x584
																	if(__NFUN_122__(temp2, "-"))
																	{
																		bAddModifier = false;
																	}
																	// End:0x5CB
																	if(__NFUN_122__(temp2, "o"))
																	{
																		SystemPage.ChangeOp(Temp3, Chop(ParseDelimited(Line, " ", i)), bAddModifier);
																		__NFUN_165__(i);
																	}
																	// End:0x612
																	if(__NFUN_122__(temp2, "v"))
																	{
																		SystemPage.ChangeVoice(Temp3, Chop(ParseDelimited(Line, " ", i)), bAddModifier);
																		__NFUN_165__(i);
																	}
																	temp = __NFUN_127__(temp, 1);
																	// [Loop Continue]
																	goto J0x540;
																}
																SystemPage.ChangeMode(Temp3, ParseDelimited(Line, ":!", 2), ChopLeft(ParseDelimited(Line, " ", 4, true)));																
															}
															else
															{
																// End:0x6D8
																if(__NFUN_122__(Command, "KICK"))
																{
																	SystemPage.KickUser(Chop(ParseDelimited(Line, " ", 3)), Chop(ParseDelimited(Line, " ", 4)), ParseDelimited(Line, ":!", 2), ChopLeft(ParseDelimited(Line, ":", 3, true)));																	
																}
																else
																{
																	// End:0x726
																	if(__NFUN_122__(Command, "INVITE"))
																	{
																		SystemPage.SystemText(__NFUN_168__(__NFUN_168__(ParseDelimited(Line, ":!", 2), InviteString), ParseDelimited(Line, ":", 3)));																		
																	}
																	else
																	{
																		// End:0x9D3
																		if(__NFUN_122__(Command, "PRIVMSG"))
																		{
																			temp = Chop(ParseDelimited(Line, " ", 3));
																			temp2 = ChopLeft(ParseDelimited(Line, " ", 4, true));
																			// End:0x850
																			if(__NFUN_130__(__NFUN_130__(__NFUN_122__(__NFUN_127__(temp2, 1, 7), "ACTION "), __NFUN_154__(__NFUN_237__(__NFUN_128__(temp2, 1)), 1)), __NFUN_154__(__NFUN_237__(__NFUN_234__(temp2, 1)), 1)))
																			{
																				temp2 = __NFUN_127__(temp2, 8);
																				temp2 = __NFUN_128__(temp2, __NFUN_147__(__NFUN_125__(temp2), 1));
																				// End:0x828
																				if(__NFUN_130__(__NFUN_123__(temp, ""), __NFUN_155__(__NFUN_126__("&#@", __NFUN_128__(temp, 1)), -1)))
																				{
																					SystemPage.ChannelAction(temp, ParseDelimited(Line, ":!", 2), temp2);																					
																				}
																				else
																				{
																					SystemPage.PrivateAction(ParseDelimited(Line, ":!", 2), temp2);
																				}																				
																			}
																			else
																			{
																				// End:0x95A
																				if(__NFUN_130__(__NFUN_154__(__NFUN_237__(__NFUN_128__(temp2, 1)), 1), __NFUN_154__(__NFUN_237__(__NFUN_234__(temp2, 1)), 1)))
																				{
																					temp2 = __NFUN_127__(temp2, 1, __NFUN_147__(__NFUN_125__(temp2), 2));
																					switch(temp2)
																					{
																						// End:0x927
																						case "VERSION":
																							SendBufferedData(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("NOTICE ", ParseDelimited(Line, ":!", 2)), " :"), __NFUN_236__(1)), "VERSION "), VersionString), Level.EngineVersion), __NFUN_236__(1)), CRLF));
																							SystemPage.CTCP(temp, ParseDelimited(Line, ":!", 2), temp2);
																							// End:0x957
																							break;
																						// End:0xFFFF
																						default:
																							SystemPage.CTCP(temp, ParseDelimited(Line, ":!", 2), temp2);
																							// End:0x957
																							break;
																							break;
																					}																					
																				}
																				else
																				{
																					// End:0x9AE
																					if(__NFUN_130__(__NFUN_123__(temp, ""), __NFUN_155__(__NFUN_126__("&#@", __NFUN_128__(temp, 1)), -1)))
																					{
																						SystemPage.ChannelText(temp, ParseDelimited(Line, ":!", 2), temp2);																						
																					}
																					else
																					{
																						SystemPage.PrivateText(ParseDelimited(Line, ":!", 2), temp2);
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
	return;
}
