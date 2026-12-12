Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local @NULL P;

	super(P2GameInfoSingle).GameInfoIsNowValid();
	// End:0x13
	if(__NFUN_129__(IsSecondWeek()))
	{
		return;
	}
	// End:0x20
	if(__NFUN_129__(IsApocalypse()))
	{
		return;
	}
	// End:0x3F8
	foreach __NFUN_313__(Class'Postal2Game.P2Pawn', P)
	{
		// End:0xFF
		if(__NFUN_132__(P.__NFUN_303__('PLRWSStaff'), P.__NFUN_303__('PLRWSFollower')))
		{
			// End:0xDD
			if(IsErrandCompleted("KillVince"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0xDA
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
		// End:0x1B8
		if(P.__NFUN_303__('PLZombie'))
		{
			// End:0x196
			if(IsErrandCompleted("KillMikeJ"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x193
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
		// End:0x270
		if(P.__NFUN_303__('Farcii'))
		{
			// End:0x24E
			if(IsErrandCompleted("KillZack"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x24B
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
		// End:0x328
		if(P.__NFUN_303__('Colemen'))
		{
			// End:0x306
			if(IsErrandCompleted("KillGary"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x303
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
		// End:0x3F7
		if(__NFUN_132__(P.__NFUN_303__('PLFanatics'), P.__NFUN_303__('PLKumquat')))
		{
			// End:0x3D5
			if(IsErrandCompleted("KillOsama"))
			{
				P.bPlayerIsEnemy = false;
				P.bPlayerIsFriend = true;
				// End:0x3D2
				if(__NFUN_177__(__NFUN_172__(P.HealthMax, float(4)), P.FriendDamageThreshold))
				{
					P.FriendDamageThreshold = __NFUN_172__(P.HealthMax, float(4));
				}
				// End:0x3F7
				continue;
			}
			P.bPlayerIsEnemy = true;
			P.bPlayerIsFriend = false;
		}		
	}	
	return;
}
