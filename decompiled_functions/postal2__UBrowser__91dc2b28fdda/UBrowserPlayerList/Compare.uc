Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPlayerList.Compare'
function Compare()
{
	local @NULL t;

	// End:0x11
	if(__NFUN_114__(B, none))
	{
		return -1;
	}
	pt = UBrowserPlayerList(t);
	pb = UBrowserPlayerList(B);
	switch(UBrowserPlayerList(Sentinel).SortColumn)
	{
		// End:0xCF
		case 0:
			// End:0x7D
			if(__NFUN_115__(__NFUN_235__(pt.PlayerName), __NFUN_235__(pb.PlayerName)))
			{
				Result = -1;				
			}
			else
			{
				// End:0xA8
				if(__NFUN_116__(pt.PlayerName, pb.PlayerName))
				{
					Result = 1;					
				}
				else
				{
					Result = __NFUN_147__(pt.PlayerPing, pb.PlayerPing);
				}
			}
			// End:0x3B7
			break;
		// End:0x166
		case 1:
			// End:0x102
			if(__NFUN_151__(pt.PlayerFrags, pb.PlayerFrags))
			{
				Result = -1;				
			}
			else
			{
				// End:0x12D
				if(__NFUN_150__(pt.PlayerFrags, pb.PlayerFrags))
				{
					Result = 1;					
				}
				else
				{
					// End:0x15C
					if(__NFUN_115__(pt.PlayerName, pb.PlayerName))
					{
						Result = -1;						
					}
					else
					{
						Result = 1;
					}
				}
			}
			// End:0x3B7
			break;
		// End:0x1FE
		case 2:
			// End:0x19A
			if(__NFUN_150__(pt.PlayerPing, pb.PlayerPing))
			{
				Result = -1;				
			}
			else
			{
				// End:0x1C5
				if(__NFUN_151__(pt.PlayerPing, pb.PlayerPing))
				{
					Result = 1;					
				}
				else
				{
					// End:0x1F4
					if(__NFUN_115__(pt.PlayerName, pb.PlayerName))
					{
						Result = -1;						
					}
					else
					{
						Result = 1;
					}
				}
			}
			// End:0x3B7
			break;
		// End:0x296
		case 3:
			// End:0x232
			if(__NFUN_116__(pt.PlayerTeam, pb.PlayerTeam))
			{
				Result = -1;				
			}
			else
			{
				// End:0x25D
				if(__NFUN_115__(pt.PlayerTeam, pb.PlayerTeam))
				{
					Result = 1;					
				}
				else
				{
					// End:0x28C
					if(__NFUN_115__(pt.PlayerName, pb.PlayerName))
					{
						Result = -1;						
					}
					else
					{
						Result = 1;
					}
				}
			}
			// End:0x3B7
			break;
		// End:0x31C
		case 4:
			// End:0x2CA
			if(__NFUN_115__(pt.PlayerCharacter, pb.PlayerCharacter))
			{
				Result = -1;				
			}
			else
			{
				// End:0x2F5
				if(__NFUN_116__(pt.PlayerCharacter, pb.PlayerCharacter))
				{
					Result = 1;					
				}
				else
				{
					Result = __NFUN_147__(pt.PlayerPing, pb.PlayerPing);
				}
			}
			// End:0x3B7
			break;
		// End:0x3B4
		case 5:
			// End:0x350
			if(__NFUN_150__(pt.PlayerID, pb.PlayerID))
			{
				Result = -1;				
			}
			else
			{
				// End:0x37B
				if(__NFUN_151__(pt.PlayerID, pb.PlayerID))
				{
					Result = 1;					
				}
				else
				{
					// End:0x3AA
					if(__NFUN_115__(pt.PlayerName, pb.PlayerName))
					{
						Result = -1;						
					}
					else
					{
						Result = 1;
					}
				}
			}
			// End:0x3B7
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x3DB
	if(UBrowserPlayerList(Sentinel).bDescending)
	{
		Result = __NFUN_143__(Result);
	}
	return Result;
	return;
}
