Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryDefaultsMaps'
function QueryDefaultsMaps()
{
	local @NULL Request;

	GameType = string(Level.Game.Class);
	MapListType = Request.GetVariable("MapListType", "Custom");
	ReloadExcludeMaps(ExcludeMaps, GameType);
	ReloadIncludeMaps(ExcludeMaps, IncludeMaps, GameType);
	// End:0xFD
	if(__NFUN_123__(Request.GetVariable("MapListSet", ""), ""))
	{
		MapListType = Request.GetVariable("MapListSelect", "Custom");
		// End:0xFA
		if(__NFUN_123__(MapListType, "Custom"))
		{
			ApplyMapList(ExcludeMaps, IncludeMaps, GameType, MapListType);
			UpdateDefaultMaps(GameType, IncludeMaps);
		}		
	}
	else
	{
		// End:0x262
		if(__NFUN_123__(Request.GetVariable("AddMap", ""), ""))
		{
			Count = Request.GetVariableCount("ExcludeMapsSelect");
			i = 0;
			J0x14C:

			// End:0x241 [Loop If]
			if(__NFUN_150__(i, Count))
			{
				// End:0x237
				if(__NFUN_119__(ExcludeMaps, none))
				{
					TempItem = ExcludeMaps.DeleteElement(ExcludeMaps, Request.GetVariableNumber("ExcludeMapsSelect", i));
					// End:0x1F3
					if(__NFUN_119__(TempItem, none))
					{
						TempItem.bJustMoved = true;
						// End:0x1DC
						if(__NFUN_114__(IncludeMaps, none))
						{
							IncludeMaps = TempItem;							
						}
						else
						{
							IncludeMaps.AddElement(TempItem);
						}
						// [Explicit Continue]
						goto J0x237;
					}
					__NFUN_231__(__NFUN_112__("Exclude map not found: ", Request.GetVariableNumber("ExcludeMapsSelect", i)));
				}
				J0x237:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x14C;
			}
			MapListType = "Custom";
			UpdateDefaultMaps(GameType, IncludeMaps);			
		}
		else
		{
			// End:0x3F6
			if(__NFUN_130__(__NFUN_123__(Request.GetVariable("DelMap", ""), ""), __NFUN_151__(Request.GetVariableCount("IncludeMapsSelect"), 0)))
			{
				Count = Request.GetVariableCount("IncludeMapsSelect");
				i = 0;
				J0x2DB:

				// End:0x3D5 [Loop If]
				if(__NFUN_150__(i, Count))
				{
					// End:0x3CB
					if(__NFUN_119__(IncludeMaps, none))
					{
						TempItem = IncludeMaps.DeleteElement(IncludeMaps, Request.GetVariableNumber("IncludeMapsSelect", i));
						// End:0x387
						if(__NFUN_119__(TempItem, none))
						{
							TempItem.bJustMoved = true;
							// End:0x36B
							if(__NFUN_114__(ExcludeMaps, none))
							{
								ExcludeMaps = TempItem;								
							}
							else
							{
								ExcludeMaps.AddSortedElement(ExcludeMaps, TempItem);
							}
							// [Explicit Continue]
							goto J0x3CB;
						}
						__NFUN_231__(__NFUN_112__("Include map not found: ", Request.GetVariableNumber("IncludeMapsSelect", i)));
					}
					J0x3CB:

					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x2DB;
				}
				MapListType = "Custom";
				UpdateDefaultMaps(GameType, IncludeMaps);				
			}
			else
			{
				// End:0x4AB
				if(__NFUN_123__(Request.GetVariable("AddAllMap", ""), ""))
				{
					J0x419:

					// End:0x48A [Loop If]
					if(__NFUN_119__(ExcludeMaps, none))
					{
						TempItem = ExcludeMaps.DeleteElement(ExcludeMaps);
						// End:0x487
						if(__NFUN_119__(TempItem, none))
						{
							TempItem.bJustMoved = true;
							// End:0x473
							if(__NFUN_114__(IncludeMaps, none))
							{
								IncludeMaps = TempItem;								
							}
							else
							{
								IncludeMaps.AddElement(TempItem);
							}
						}
						// [Loop Continue]
						goto J0x419;
					}
					MapListType = "Custom";
					UpdateDefaultMaps(GameType, IncludeMaps);					
				}
				else
				{
					// End:0x565
					if(__NFUN_123__(Request.GetVariable("DelAllMap", ""), ""))
					{
						J0x4CE:

						// End:0x544 [Loop If]
						if(__NFUN_119__(IncludeMaps, none))
						{
							TempItem = IncludeMaps.DeleteElement(IncludeMaps);
							// End:0x541
							if(__NFUN_119__(TempItem, none))
							{
								TempItem.bJustMoved = true;
								// End:0x528
								if(__NFUN_114__(ExcludeMaps, none))
								{
									ExcludeMaps = TempItem;									
								}
								else
								{
									ExcludeMaps.AddSortedElement(ExcludeMaps, TempItem);
								}
							}
							// [Loop Continue]
							goto J0x4CE;
						}
						MapListType = "Custom";
						UpdateDefaultMaps(GameType, IncludeMaps);						
					}
					else
					{
						// End:0x7C0
						if(__NFUN_123__(Request.GetVariable("MoveMap", ""), ""))
						{
							MoveCount = int(__NFUN_186__(float(Request.GetVariable("MoveMapCount"))));
							// End:0x7C0
							if(__NFUN_155__(MoveCount, 0))
							{
								Count = Request.GetVariableCount("IncludeMapsSelect");
								// End:0x6F7
								if(__NFUN_124__(Request.GetVariable("MoveMap"), "Down"))
								{
									TempItem = IncludeMaps;
									J0x610:

									// End:0x63B [Loop If]
									if(__NFUN_119__(TempItem.Next, none))
									{
										TempItem = TempItem.Next;
										// [Loop Continue]
										goto J0x610;
									}
									TempItem = TempItem;
									J0x646:

									// End:0x6F4 [Loop If]
									if(__NFUN_119__(TempItem, none))
									{
										i = 0;
										J0x658:

										// End:0x6DD [Loop If]
										if(__NFUN_150__(i, Count))
										{
											// End:0x6D3
											if(__NFUN_124__(TempItem.Data, Request.GetVariableNumber("IncludeMapsSelect", i)))
											{
												TempItem.bJustMoved = true;
												IncludeMaps.MoveElementDown(IncludeMaps, TempItem, MoveCount);
												// [Explicit Break]
												goto J0x6DD;
											}
											__NFUN_165__(i);
											// [Loop Continue]
											goto J0x658;
										}
										J0x6DD:

										TempItem = TempItem.Prev;
										// [Loop Continue]
										goto J0x646;
									}									
								}
								else
								{
									TempItem = IncludeMaps;
									J0x702:

									// End:0x7B0 [Loop If]
									if(__NFUN_119__(TempItem, none))
									{
										i = 0;
										J0x714:

										// End:0x799 [Loop If]
										if(__NFUN_150__(i, Count))
										{
											// End:0x78F
											if(__NFUN_124__(TempItem.Data, Request.GetVariableNumber("IncludeMapsSelect", i)))
											{
												TempItem.bJustMoved = true;
												IncludeMaps.MoveElementUp(IncludeMaps, TempItem, MoveCount);
												// [Explicit Break]
												goto J0x799;
											}
											__NFUN_165__(i);
											// [Loop Continue]
											goto J0x714;
										}
										J0x799:

										TempItem = TempItem.Next;
										// [Loop Continue]
										goto J0x702;
									}
								}
								UpdateDefaultMaps(GameType, IncludeMaps);
							}
						}
					}
				}
			}
		}
	}
	Response.Subst("MapListType", MapListType);
	Response.Subst("MapListOptions", GenerateMapListOptions(GameType, MapListType));
	Response.Subst("ExcludeMapsOptions", GenerateMapListSelect(ExcludeMaps));
	Response.Subst("IncludeMapsOptions", GenerateMapListSelect(IncludeMaps));
	Response.Subst("PostAction", DefaultsMapsPage);
	Response.Subst("GameType", GameType);
	Response.IncludeUHTM(__NFUN_112__(DefaultsMapsPage, htm));
	Response.ClearSubst();
	return;
}
