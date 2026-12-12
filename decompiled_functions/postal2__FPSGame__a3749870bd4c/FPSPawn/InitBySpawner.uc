Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	StartTimeTillStasis = initsp.InitTimeTillStasis;
	// End:0x33
	if(__NFUN_154__(initsp.InitbCanEnterHomes, 0))
	{
		bCanEnterHomes = false;		
	}
	else
	{
		// End:0x4F
		if(__NFUN_154__(initsp.InitbCanEnterHomes, 1))
		{
			bCanEnterHomes = true;
		}
	}
	HomeTag = initsp.InitHomeTag;
	// End:0x82
	if(__NFUN_154__(initsp.InitbPlayerIsFriend, 0))
	{
		bPlayerIsFriend = false;		
	}
	else
	{
		// End:0x9E
		if(__NFUN_154__(initsp.InitbPlayerIsFriend, 1))
		{
			bPlayerIsFriend = true;
		}
	}
	// End:0xBD
	if(__NFUN_154__(initsp.InitbPlayerIsEnemy, 0))
	{
		bPlayerIsEnemy = false;		
	}
	else
	{
		// End:0xD9
		if(__NFUN_154__(initsp.InitbPlayerIsEnemy, 1))
		{
			bPlayerIsEnemy = true;
		}
	}
	// End:0x102
	if(__NFUN_123__(initsp.InitGang, ""))
	{
		Gang = initsp.InitGang;
	}
	AIScriptTag = initsp.InitAIScriptTag;
	StartAnimation = initsp.InitStartAnimation;
	// End:0x149
	if(__NFUN_154__(initsp.InitbKeepForMovie, 0))
	{
		bKeepForMovie = false;		
	}
	else
	{
		// End:0x165
		if(__NFUN_154__(initsp.InitbKeepForMovie, 1))
		{
			bKeepForMovie = true;
		}
	}
	// End:0x1A0
	if(__NFUN_181__(initsp.InitHealthMax, float(-1)))
	{
		HealthMax = initsp.InitHealthMax;
		Health = int(HealthMax);
	}
	// End:0x1BF
	if(__NFUN_154__(initsp.InitbIgnoresSenses, 0))
	{
		bIgnoresSenses = false;		
	}
	else
	{
		// End:0x1DB
		if(__NFUN_154__(initsp.InitbIgnoresSenses, 1))
		{
			bIgnoresSenses = true;
		}
	}
	// End:0x209
	if(__NFUN_181__(initsp.InitDonutLove, float(-1)))
	{
		DonutLove = initsp.InitDonutLove;
	}
	// End:0x228
	if(__NFUN_154__(initsp.InitbAngryWithHomeInvaders, 0))
	{
		bAngryWithHomeInvaders = false;		
	}
	else
	{
		// End:0x244
		if(__NFUN_154__(initsp.InitbAngryWithHomeInvaders, 1))
		{
			bAngryWithHomeInvaders = true;
		}
	}
	// End:0x272
	if(__NFUN_181__(initsp.InitDamageMult, float(-1)))
	{
		DamageMult = initsp.InitDamageMult;
	}
	// End:0x29E
	if(__NFUN_255__(initsp.InitHeroTag, 'None'))
	{
		HeroTag = initsp.InitHeroTag;
	}
	// End:0x2CC
	if(__NFUN_181__(initsp.InitFriendDamageThreshold, float(-1)))
	{
		FriendDamageThreshold = initsp.InitFriendDamageThreshold;
	}
	// End:0x2EB
	if(__NFUN_154__(initsp.InitbBodyDisappears, 0))
	{
		bBodyDisappears = false;		
	}
	else
	{
		// End:0x307
		if(__NFUN_154__(initsp.InitbBodyDisappears, 1))
		{
			bBodyDisappears = true;
		}
	}
	// End:0x326
	if(__NFUN_154__(initsp.InitbReportDeath, 0))
	{
		bReportDeath = false;		
	}
	else
	{
		// End:0x342
		if(__NFUN_154__(initsp.InitbReportDeath, 1))
		{
			bReportDeath = true;
		}
	}
	// End:0x361
	if(__NFUN_154__(initsp.InitbIgnoresHearing, 0))
	{
		bIgnoresHearing = false;		
	}
	else
	{
		// End:0x37D
		if(__NFUN_154__(initsp.InitbIgnoresHearing, 1))
		{
			bIgnoresHearing = true;
		}
	}
	// End:0x39C
	if(__NFUN_154__(initsp.InitbUsePawnSlider, 0))
	{
		bUsePawnSlider = false;		
	}
	else
	{
		// End:0x3B8
		if(__NFUN_154__(initsp.InitbUsePawnSlider, 1))
		{
			bUsePawnSlider = true;
		}
	}
	// End:0x3D7
	if(__NFUN_154__(initsp.InitbUseForErrands, 0))
	{
		bUseForErrands = false;		
	}
	else
	{
		// End:0x3F3
		if(__NFUN_154__(initsp.InitbUseForErrands, 1))
		{
			bUseForErrands = true;
		}
	}
	// End:0x412
	if(__NFUN_154__(initsp.InitbNoTriggerAttackPlayer, 0))
	{
		bNoTriggerAttackPlayer = false;		
	}
	else
	{
		// End:0x42E
		if(__NFUN_154__(initsp.InitbNoTriggerAttackPlayer, 1))
		{
			bNoTriggerAttackPlayer = true;
		}
	}
	// End:0x44D
	if(__NFUN_154__(initsp.InitbPersistent, 0))
	{
		bPersistent = false;		
	}
	else
	{
		// End:0x469
		if(__NFUN_154__(initsp.InitbPersistent, 1))
		{
			bPersistent = true;
		}
	}
	// End:0x488
	if(__NFUN_154__(initsp.InitbCanTeleportWithPlayer, 0))
	{
		bCanTeleportWithPlayer = false;		
	}
	else
	{
		// End:0x4A4
		if(__NFUN_154__(initsp.InitbCanTeleportWithPlayer, 1))
		{
			bCanTeleportWithPlayer = true;
		}
	}
	// End:0x4D2
	if(__NFUN_181__(initsp.InitSeeViewCone, float(-1)))
	{
		SeeViewCone = initsp.InitSeeViewCone;
	}
	// End:0x4F1
	if(__NFUN_154__(initsp.InitbFriendWithAuthority, 0))
	{
		bFriendWithAuthority = false;		
	}
	else
	{
		// End:0x50D
		if(__NFUN_154__(initsp.InitbFriendWithAuthority, 1))
		{
			bFriendWithAuthority = true;
		}
	}
	// End:0x52C
	if(__NFUN_154__(initsp.InitbRiotMode, 0))
	{
		bRiotMode = false;		
	}
	else
	{
		// End:0x548
		if(__NFUN_154__(initsp.InitbRiotMode, 1))
		{
			bRiotMode = true;
		}
	}
	return;
}
