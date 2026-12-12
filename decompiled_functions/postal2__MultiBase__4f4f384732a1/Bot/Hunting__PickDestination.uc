Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Hunting.PickDestination'
function PickDestination()
{
	local @NULL nextSpot;

	// End:0x1B
	if(__NFUN_130__(LostContact(9.0000000), LoseEnemy()))
	{
		return;
	}
	// End:0x44
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
	{
		WhatToDoNext();
		return;
	}
	// End:0x6B
	if(__NFUN_177__(Pawn.JumpZ, float(0)))
	{
		Pawn.bCanJump = true;
	}
	// End:0xEF
	if(__NFUN_520__(Enemy))
	{
		BlockedPath = none;
		// End:0xD2
		if(__NFUN_130__(__NFUN_130__(LostContact(6.0000000), __NFUN_176__(__NFUN_219__(__NFUN_216__(Enemy.Location, Pawn.Location), Vector(Pawn.Rotation)), float(0))), LoseEnemy()))
		{
			return;
		}
		Destination = Enemy.Location;
		MoveTarget = none;
		return;
	}
	ViewSpot = __NFUN_215__(Pawn.Location, __NFUN_213__(Pawn.BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
	bCanSeeLastSeen = __NFUN_130__(bEnemyInfoValid, __NFUN_548__(LastSeenPos, ViewSpot));
	// End:0x23A
	if(Squad.BeDevious())
	{
		// End:0x20F
		if(__NFUN_114__(BlockedPath, none))
		{
			// End:0x1E4
			if(__NFUN_119__(__NFUN_517__(Enemy), none))
			{
				i = 0;
				J0x173:

				// End:0x1E1 [Loop If]
				if(__NFUN_150__(i, 16))
				{
					// End:0x19B
					if(__NFUN_114__(NavigationPoint(RouteCache[i]), none))
					{
						// [Explicit Break]
						goto J0x1E1;
						// [Explicit Continue]
						goto J0x1D7;
					}
					// End:0x1D7
					if(Enemy.Controller.__NFUN_514__(RouteCache[i]))
					{
						BlockedPath = NavigationPoint(RouteCache[i]);
						// [Explicit Break]
						goto J0x1E1;
					}
					J0x1D7:

					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x173;
				}
				J0x1E1:
				
			}
			else
			{
				// End:0x1F9
				if(CanStakeOut())
				{
					__NFUN_113__('StakeOut');
					return;					
				}
				else
				{
					// End:0x207
					if(LoseEnemy())
					{
						return;						
					}
					else
					{
						DoRetreat();
						return;
					}
				}
			}
		}
		__NFUN_522__();
		BlockedPath.cost = 1500;
		// End:0x237
		if(FindBestPathToward(Enemy, false))
		{
			return;
		}		
	}
	else
	{
		// End:0x24B
		if(FindBestPathToward(Enemy, true))
		{
			return;
		}
	}
	// End:0x293
	if(__NFUN_130__(bSoaking, __NFUN_155__(int(Physics), int(2))))
	{
		SoakStop(__NFUN_112__("COULDN'T FIND PATH TO ENEMY ", string(Enemy)));
	}
	MoveTarget = none;
	// End:0x2B2
	if(__NFUN_130__(__NFUN_129__(bEnemyInfoValid), LoseEnemy()))
	{
		return;
	}
	Destination = LastSeeingPos;
	bEnemyInfoValid = false;
	// End:0x317
	if(__NFUN_130__(__NFUN_548__(Enemy.Location, ViewSpot), __NFUN_177__(__NFUN_225__(__NFUN_216__(Pawn.Location, Destination)), Pawn.CollisionRadius)))
	{
		SeePlayer(Enemy);
		return;
	}
	posZ = __NFUN_175__(__NFUN_174__(LastSeenPos.Z, Pawn.CollisionHeight), Enemy.CollisionHeight);
	nextSpot = __NFUN_216__(LastSeenPos, __NFUN_212__(__NFUN_226__(Enemy.Velocity), Pawn.CollisionRadius));
	nextSpot.Z = posZ;
	// End:0x3A2
	if(__NFUN_548__(nextSpot, ViewSpot))
	{
		Destination = nextSpot;		
	}
	else
	{
		// End:0x3B9
		if(bCanSeeLastSeen)
		{
			Destination = LastSeenPos;			
		}
		else
		{
			Destination = LastSeenPos;
			// End:0x46D
			if(__NFUN_129__(__NFUN_548__(LastSeenPos, ViewSpot)))
			{
				// End:0x426
				if(__NFUN_132__(__NFUN_526__(__NFUN_226__(__NFUN_216__(LastSeenPos, ViewSpot))), FindViewSpot()))
				{
					// End:0x417
					if(__NFUN_154__(int(Pawn.Physics), int(2)))
					{
						SetFall();						
					}
					else
					{
						__NFUN_113__('Hunting', 'AdjustFromWall');
					}					
				}
				else
				{
					// End:0x46B
					if(__NFUN_132__(__NFUN_176__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), float(2000)), __NFUN_129__(LoseEnemy())))
					{
						__NFUN_113__('StakeOut');
						return;						
					}
					else
					{
						return;
					}
				}
			}
		}
	}
	return;
}
