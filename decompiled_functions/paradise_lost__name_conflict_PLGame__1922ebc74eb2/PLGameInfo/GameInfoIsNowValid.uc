Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local @NULL P;

	super(P2GameInfoSingle).GameInfoIsNowValid();
	// End:0x13
	if(__NFUN_129__(IsApocalypse()))
	{
		return;
	}
	// End:0x3EB
	foreach __NFUN_313__(Class'Postal2Game.P2Pawn', P)
	{
		// End:0xF2
		if(__NFUN_132__(P.__NFUN_303__('PLRWSStaff'), P.__NFUN_303__('PLRWSFollower')))
		{
			// End:0xD0
			if(IsErrandCompleted("KillVince"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0xCD
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}				
			}
			else
			{
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}
		}
		// End:0x1AB
		if(P.__NFUN_303__('PLZombie'))
		{
			// End:0x189
			if(IsErrandCompleted("KillMikeJ"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x186
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}				
			}
			else
			{
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}
		}
		// End:0x263
		if(P.__NFUN_303__('Farcii'))
		{
			// End:0x241
			if(IsErrandCompleted("KillZack"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x23E
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}				
			}
			else
			{
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}
		}
		// End:0x31B
		if(P.__NFUN_303__('Colemen'))
		{
			// End:0x2F9
			if(IsErrandCompleted("KillGary"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x2F6
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}				
			}
			else
			{
				P.bPlayerIsEnemy = true;
				P.bPlayerIsFriend = false;
			}
		}
		// End:0x3EA
		if(__NFUN_132__(P.__NFUN_303__('PLFanatics'), P.__NFUN_303__('PLKumquat')))
		{
			// End:0x3C8
			if(IsErrandCompleted("KillOsama"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x3C5
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}
				// End:0x3EA
				continue;
			}
			P.bPlayerIsEnemy = true;
			P.bPlayerIsFriend = false;
		}		
	}	
	return;
}
