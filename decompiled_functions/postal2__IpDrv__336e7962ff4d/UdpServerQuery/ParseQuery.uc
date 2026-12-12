Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.ParseQuery'
function ParseQuery()
{
	local @NULL Addr;

	bFinalPacket = 0;
	Result = ParseNextQuery(Query, QueryType, QueryValue, QueryRest, bFinalPacket);
	// End:0x3B
	if(__NFUN_129__(Result))
	{
		return "";
	}
	// End:0x76
	if(__NFUN_122__(QueryType, "basic"))
	{
		Result = SendQueryPacket(Addr, GetBasic(), QueryNum, PacketNum, bFinalPacket);		
	}
	else
	{
		// End:0xB0
		if(__NFUN_122__(QueryType, "info"))
		{
			Result = SendQueryPacket(Addr, GetInfo(), QueryNum, PacketNum, bFinalPacket);			
		}
		else
		{
			// End:0xEB
			if(__NFUN_122__(QueryType, "rules"))
			{
				Result = SendQueryPacket(Addr, GetRules(), QueryNum, PacketNum, bFinalPacket);				
			}
			else
			{
				// End:0x165
				if(__NFUN_122__(QueryType, "players"))
				{
					// End:0x13F
					if(__NFUN_151__(Level.Game.NumPlayers, 0))
					{
						Result = SendPlayers(Addr, QueryNum, PacketNum, bFinalPacket);						
					}
					else
					{
						Result = SendQueryPacket(Addr, "", QueryNum, PacketNum, bFinalPacket);
					}					
				}
				else
				{
					// End:0x24B
					if(__NFUN_122__(QueryType, "status"))
					{
						Result = SendQueryPacket(Addr, GetBasic(), QueryNum, PacketNum, 0);
						Result = SendQueryPacket(Addr, GetInfo(), QueryNum, PacketNum, 0);
						// End:0x204
						if(__NFUN_154__(Level.Game.NumPlayers, 0))
						{
							Result = SendQueryPacket(Addr, GetRules(), QueryNum, PacketNum, bFinalPacket);							
						}
						else
						{
							Result = SendQueryPacket(Addr, GetRules(), QueryNum, PacketNum, 0);
							Result = SendPlayers(Addr, QueryNum, PacketNum, bFinalPacket);
						}						
					}
					else
					{
						// End:0x292
						if(__NFUN_122__(QueryType, "echo"))
						{
							Result = SendQueryPacket(Addr, __NFUN_112__("\\ignoring\\", QueryValue), QueryNum, PacketNum, bFinalPacket);							
						}
						else
						{
							// End:0x2EC
							if(__NFUN_122__(QueryType, "secure"))
							{
								ValidationString = __NFUN_112__("\\validate\\", GameSpyValidate(QueryValue));
								Result = SendQueryPacket(Addr, ValidationString, QueryNum, PacketNum, bFinalPacket);								
							}
							else
							{
								// End:0x335
								if(__NFUN_122__(QueryType, "level_property"))
								{
									Result = SendQueryPacket(Addr, GetLevelProperty(QueryValue), QueryNum, PacketNum, bFinalPacket);									
								}
								else
								{
									// End:0x37D
									if(__NFUN_122__(QueryType, "game_property"))
									{
										Result = SendQueryPacket(Addr, GetGameProperty(QueryValue), QueryNum, PacketNum, bFinalPacket);										
									}
									else
									{
										// End:0x3C4
										if(__NFUN_122__(QueryType, "player_property"))
										{
											Result = SendQueryPacket(Addr, GetPlayerProperty(QueryValue), QueryNum, PacketNum, bFinalPacket);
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
	return QueryRest;
	return;
}
