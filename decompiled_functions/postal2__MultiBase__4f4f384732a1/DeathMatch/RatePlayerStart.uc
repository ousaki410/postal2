Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.RatePlayerStart'
function RatePlayerStart()
{
	local @NULL N;

	P = PlayerStart(N);
	// End:0x54
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(P, none), __NFUN_129__(P.bEnabled)), P.PhysicsVolume.bWaterVolume))
	{
		return -10000000.0000000;
	}
	// End:0x74
	if(P.bPrimaryStart)
	{
		Score = 10000000.0000000;		
	}
	else
	{
		Score = 5000000.0000000;
	}
	// End:0xAE
	if(__NFUN_132__(__NFUN_114__(N, LastStartSpot), __NFUN_114__(N, LastPlayerStartSpot)))
	{
		__NFUN_185__(Score, 10000.0000000);		
	}
	else
	{
		__NFUN_184__(Score, __NFUN_171__(float(3000), __NFUN_195__()));
	}
	// End:0x121
	if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, P.LastSpawnCampTime), float(30)))
	{
		Score = __NFUN_175__(Score, __NFUN_171__(__NFUN_174__(__NFUN_175__(float(30), P.LastSpawnCampTime), Level.TimeSeconds), float(1000)));
	}
	OtherPlayer = Level.ControllerList;
	J0x135:

	// End:0x30F [Loop If]
	if(__NFUN_119__(OtherPlayer, none))
	{
		// End:0x2F8
		if(__NFUN_130__(OtherPlayer.bIsPlayer, __NFUN_119__(OtherPlayer.Pawn, none)))
		{
			// End:0x1AA
			if(__NFUN_114__(OtherPlayer.Pawn.Region.Zone, N.Region.Zone))
			{
				__NFUN_185__(Score, float(1500));
			}
			NextDist = __NFUN_225__(__NFUN_216__(OtherPlayer.Pawn.Location, N.Location));
			// End:0x222
			if(__NFUN_176__(NextDist, __NFUN_174__(OtherPlayer.Pawn.CollisionRadius, OtherPlayer.Pawn.CollisionHeight)))
			{
				__NFUN_185__(Score, 1000000.0000000);				
			}
			else
			{
				// End:0x276
				if(__NFUN_130__(__NFUN_176__(NextDist, float(3000)), __NFUN_548__(N.Location, OtherPlayer.Pawn.Location)))
				{
					__NFUN_185__(Score, __NFUN_175__(10000.0000000, NextDist));					
				}
				else
				{
					// End:0x2F8
					if(__NFUN_154__(__NFUN_146__(NumPlayers, NumBots), 2))
					{
						__NFUN_184__(Score, __NFUN_171__(float(2), __NFUN_225__(__NFUN_216__(OtherPlayer.Pawn.Location, N.Location))));
						// End:0x2F8
						if(__NFUN_548__(N.Location, OtherPlayer.Pawn.Location))
						{
							__NFUN_185__(Score, float(10000));
						}
					}
				}
			}
		}
		OtherPlayer = OtherPlayer.nextController;
		// [Loop Continue]
		goto J0x135;
	}
	return __NFUN_245__(Score, 5.0000000);
	return;
}
