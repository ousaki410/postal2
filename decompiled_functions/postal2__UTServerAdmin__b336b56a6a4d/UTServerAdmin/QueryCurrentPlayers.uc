Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentPlayers'
function QueryCurrentPlayers()
{
	local @NULL Request;

	Sort = Request.GetVariable("Sort", "Name");
	P = Level.ControllerList;
	J0x35:

	// End:0x1E3 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x1BE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bDeleteMe), P.bIsPlayer), __NFUN_119__(P.PlayerReplicationInfo, none)), __NFUN_119__(PlayerController(P), none)), __NFUN_119__(NetConnection(PlayerController(P).Player), none)))
		{
			// End:0x138
			if(__NFUN_123__(Request.GetVariable(__NFUN_112__("BanPlayer", string(P.PlayerReplicationInfo.PlayerID))), ""))
			{
				P.Level.Game.KickBan(P.PlayerReplicationInfo.PlayerName);
				P.bIsPlayer = false;				
			}
			else
			{
				// End:0x1BE
				if(__NFUN_123__(Request.GetVariable(__NFUN_112__("KickPlayer", string(P.PlayerReplicationInfo.PlayerID))), ""))
				{
					P.Level.Game.Kick(P.PlayerReplicationInfo.PlayerName);
					P.bIsPlayer = false;
				}
			}
		}
		// End:0x1CC
		if(__NFUN_114__(P, none))
		{
			// [Explicit Break]
			goto J0x1E3;
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x35;
	}
	J0x1E3:

	// End:0x263
	if(__NFUN_123__(Request.GetVariable("SetMinPlayers", ""), ""))
	{
		MPGameInfo(Level.Game).MinPlayers = __NFUN_249__(__NFUN_250__(int(Request.GetVariable("MinPlayers", string(0))), 0), 8);
		Level.Game.__NFUN_536__();
	}
	P = Level.ControllerList;
	J0x277:

	// End:0x7EF [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x7D8
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bDeleteMe), P.bIsPlayer), __NFUN_114__(UTServerAdminSpectator(P), none)))
		{
			__NFUN_165__(PawnCount);
			TempItem = new (none) Class'UTServerAdmin.ListItem';
			// End:0x33C
			if(P.PlayerReplicationInfo.bBot)
			{
				TempItem.Data = "<tr><td width=\"1%\" colspan=2>&nbsp;</td>";
				TempStr = "&nbsp;(Bot)";				
			}
			else
			{
				TempItem.Data = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("<tr><td width=\"1%\"><div align=\"center\"><input type=\"checkbox\" name=\"KickPlayer", string(P.PlayerReplicationInfo.PlayerID)), "\" value=\"kick\"></div></td><td width=\"1%\"><div align=\"center\"><input type=\"checkbox\" name=\"BanPlayer"), string(P.PlayerReplicationInfo.PlayerID)), "\" value=\"ban\"></div></td>");
				// End:0x48C
				if(P.PlayerReplicationInfo.bIsSpectator)
				{
					TempStr = "&nbsp;(Spectator)";					
				}
				else
				{
					TempStr = "";
				}
			}
			// End:0x4D8
			if(__NFUN_119__(PlayerController(P), none))
			{
				IP = PlayerController(P).GetPlayerNetworkAddress();
				IP = __NFUN_128__(IP, __NFUN_126__(IP, ":"));				
			}
			else
			{
				IP = "";
			}
			// End:0x526
			if(__NFUN_119__(P.PlayerReplicationInfo.Team, none))
			{
				TempTeam = P.PlayerReplicationInfo.Team.TeamName;				
			}
			else
			{
				TempTeam = "";
			}
			TempItem.Data = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(TempItem.Data, "<td><div align=\"left\">"), P.PlayerReplicationInfo.PlayerName), TempStr), "</div></td><td width=\"1%\"><div align=\"center\">"), TempTeam), "&nbsp;</div></td><td width=\"1%\"><div align=\"center\">"), string(P.PlayerReplicationInfo.Ping)), "</div></td><td width=\"1%\"><div align=\"center\">"), string(int(P.PlayerReplicationInfo.Score))), "</div></td><td width=\"1%\"><div align=\"center\">"), IP), "</div></td></tr>");
			switch(Sort)
			{
				// End:0x6E6
				case "Name":
					TempItem.Tag = P.PlayerReplicationInfo.PlayerName;
					// End:0x7A6
					break;
				// End:0x72C
				case "Team":
					TempItem.Tag = PadLeft(P.PlayerReplicationInfo.Team.TeamName, 2, "0");
					// End:0x7A6
					break;
				// End:0x76B
				case "Ping":
					TempItem.Tag = PadLeft(string(P.PlayerReplicationInfo.Ping), 4, "0");
					// End:0x7A6
					break;
				// End:0xFFFF
				default:
					TempItem.Tag = PadLeft(string(int(P.PlayerReplicationInfo.Score)), 3, "0");
					// End:0x7A6
					break;
					break;
			}
			// End:0x7BF
			if(__NFUN_114__(PlayerList, none))
			{
				PlayerList = TempItem;				
			}
			else
			{
				PlayerList.AddSortedElement(PlayerList, TempItem);
			}
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x277;
	}
	// End:0x8A1
	if(__NFUN_151__(PawnCount, 0))
	{
		// End:0x856
		if(__NFUN_124__(Sort, "Score"))
		{
			TempItem = PlayerList;
			J0x816:

			// End:0x853 [Loop If]
			if(__NFUN_119__(TempItem, none))
			{
				PlayerListSubst = __NFUN_112__(TempItem.Data, PlayerListSubst);
				TempItem = TempItem.Next;
				// [Loop Continue]
				goto J0x816;
			}			
		}
		else
		{
			TempItem = PlayerList;
			J0x861:

			// End:0x89E [Loop If]
			if(__NFUN_119__(TempItem, none))
			{
				PlayerListSubst = __NFUN_112__(PlayerListSubst, TempItem.Data);
				TempItem = TempItem.Next;
				// [Loop Continue]
				goto J0x861;
			}
		}		
	}
	else
	{
		PlayerListSubst = "<tr align=\"center\"><td colspan=\"7\">** No Players Connected **</td></tr>";
	}
	Response.Subst("PlayerList", PlayerListSubst);
	Response.Subst("CurrentGame", __NFUN_112__(__NFUN_112__(Level.Game.GameReplicationInfo.GameName, " in "), Level.Title));
	Response.Subst("PostAction", CurrentPlayersPage);
	Response.Subst("Sort", Sort);
	Response.Subst("MinPlayers", string(MPGameInfo(Level.Game).MinPlayers));
	Response.IncludeUHTM(__NFUN_112__(CurrentPlayersPage, htm));
	return;
}
