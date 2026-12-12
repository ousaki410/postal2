Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.FindPlayerStart'
function FindPlayerStart()
{
	local @NULL Player;

	// End:0x89
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Player, none), __NFUN_119__(Player.StartSpot, none)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_132__(bWaitingToStartMatch, __NFUN_130__(__NFUN_119__(Player.PlayerReplicationInfo, none), Player.PlayerReplicationInfo.bWaitingPlayer))))
	{
		return Player.StartSpot;
	}
	// End:0xC9
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		N = GameRulesModifiers.FindPlayerStart(Player, InTeam, incomingName);
		// End:0xC9
		if(__NFUN_119__(N, none))
		{
			return N;
		}
	}
	// End:0x108
	if(__NFUN_123__(incomingName, ""))
	{
		// End:0x107
		foreach __NFUN_304__(Class'Engine.Teleporter', Tel)
		{
			// End:0x106
			if(__NFUN_124__(string(Tel.Tag), incomingName))
			{				
				return Tel;
			}			
		}		
	}
	// End:0x17C
	if(__NFUN_130__(__NFUN_119__(Player, none), __NFUN_119__(Player.PlayerReplicationInfo, none)))
	{
		// End:0x171
		if(__NFUN_119__(Player.PlayerReplicationInfo.Team, none))
		{
			Team = byte(Player.PlayerReplicationInfo.Team.TeamIndex);			
		}
		else
		{
			Team = 0;
		}		
	}
	else
	{
		Team = InTeam;
	}
	N = Level.NavigationPointList;
	J0x19B:

	// End:0x1FD [Loop If]
	if(__NFUN_119__(N, none))
	{
		NewRating = RatePlayerStart(N, InTeam, Player);
		// End:0x1E6
		if(__NFUN_177__(NewRating, BestRating))
		{
			BestRating = NewRating;
			BestStart = N;
		}
		N = N.nextNavigationPoint;
		// [Loop Continue]
		goto J0x19B;
	}
	// End:0x288
	if(__NFUN_114__(BestStart, none))
	{
		__NFUN_231__("Warning - PATHS NOT DEFINED or NO PLAYERSTART");
		// End:0x287
		foreach __NFUN_304__(Class'Engine.NavigationPoint', N)
		{
			NewRating = RatePlayerStart(N, 0, Player);
			// End:0x286
			if(__NFUN_177__(NewRating, BestRating))
			{
				BestRating = NewRating;
				BestStart = N;
			}			
		}		
	}
	return BestStart;
	return;
}
