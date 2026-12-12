Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.GetPlayer'
function GetPlayer()
{
	local @NULL P;

	PlayerName = P.PlayerReplicationInfo.PlayerName;
	ReplaceText(PlayerName, "\\", "");
	ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__("\\player_", string(PlayerNum)), "\\"), PlayerName);
	ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\frags_"), string(PlayerNum)), "\\"), string(int(P.PlayerReplicationInfo.Score)));
	ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\ping_"), string(PlayerNum)), "\\"), P.ConsoleCommand("GETPING"));
	// End:0x135
	if(__NFUN_119__(P.PlayerReplicationInfo.Team, none))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\team_"), string(PlayerNum)), "\\"), P.PlayerReplicationInfo.Team.TeamName);		
	}
	else
	{
		ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\team_"), string(PlayerNum)), "\\None");
	}
	ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\character_"), string(PlayerNum)), "\\"), P.PawnClass.default.MenuName);
	// End:0x1E5
	if(P.PlayerReplicationInfo.bBot)
	{
		ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\ngsecret_"), string(PlayerNum)), "\\bot");		
	}
	else
	{
		// End:0x225
		if(P.ReceivedSecretChecksum)
		{
			ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\ngsecret_"), string(PlayerNum)), "\\true");			
		}
		else
		{
			ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\ngsecret_"), string(PlayerNum)), "\\false");
		}
	}
	return ResultSet;
	return;
}
