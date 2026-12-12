Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.WhatToDoNext'
function WhatToDoNext()
{
	local float f;

	// End:0x31
	if(__NFUN_114__(Dude, none))
	{
		LogAndGoto('Thinking',, "WhatToDoNext Dude=None");
		return;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	zdiff = __NFUN_186__(VDiff.Z);
	VDiff.Z = 0.0000000;
	XYDiff = __NFUN_225__(VDiff);
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_112__(__NFUN_112__("WhatToDoNext from '", string(__NFUN_284__())), "' XYDiff"), string(XYDiff)), "ZDiff"), string(zdiff)), "UpperLevel"), string(bIsOnUpperLevel)));
	// End:0x11C
	if(__NFUN_129__(bWaitedToAttack))
	{
		LogAndGoto('WaitToAttack',, "WhatToDoNext Wait for attack");
		return;
	}
	// End:0x14A
	if(DudeIsDead())
	{
		LogAndGoto('AWinnerIsMe',, "WhatToDoNext DudeDied");
		return;
	}
	// End:0x181
	if(DudeOutOfArena())
	{
		LogAndGoto('PerformLavaDive',, "WhatToDoNext DudeOutOfArena");
		return;		
	}
	else
	{
		// End:0x1B0
		if(__NFUN_130__(DudeOutOfRange(), __NFUN_255__(LastStateName, 'PerformVerticalMove')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformVerticalMove';
		}
		// End:0x201
		if(DudeInMeleeRange())
		{
			// End:0x1DD
			if(__NFUN_255__(LastAttackState, 'PerformPalmAttack'))
			{
				PossibleMoves.Insert(0, 1);
				PossibleMoves[0] = 'PerformPalmAttack';
			}
			// End:0x201
			if(__NFUN_255__(LastAttackState, 'PerformFistAttack'))
			{
				PossibleMoves.Insert(0, 1);
				PossibleMoves[0] = 'PerformFistAttack';
			}
		}
		// End:0x23D
		if(__NFUN_130__(__NFUN_130__(DudeInLongPunchRange(), __NFUN_129__(bIsOnUpperLevel)), __NFUN_255__(LastAttackState, 'PerformLongPunch')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformLongPunch';
		}
		// End:0x26C
		if(__NFUN_130__(DudeInFlamethrowerRange(), __NFUN_255__(LastAttackState, 'PerformFlamethrower')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformFlamethrower';
		}
		// End:0x29B
		if(__NFUN_130__(DudeInFlamethrowerRange(), __NFUN_255__(LastAttackState, 'PerformGasAttack')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformGasAttack';
		}
		// End:0x2B9
		if(CanUseGaryHeads())
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'SpitGaryHeads';
		}
		// End:0x2EA
		if(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_255__(LastAttackState, 'SpitRock')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'SpitRock';
		}
		// End:0x31B
		if(__NFUN_130__(__NFUN_129__(DudeInMeleeRange()), __NFUN_255__(LastAttackState, 'PerformLavaDive')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformLavaDive';
		}
		// End:0x375
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_129__(DudeInLongPunchRange()), bIsOnUpperLevel), __NFUN_255__(LastAttackState, 'PerformGroundPound')), __NFUN_132__(__NFUN_129__(bIsOnUpperLevel), __NFUN_255__(LastStateName, 'PerformVerticalMove'))))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformGroundPound';
		}
		// End:0x3A4
		if(__NFUN_130__(DudeInInhaleRange(), __NFUN_255__(LastAttackState, 'PerformInhaleAttack')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformInhaleAttack';
		}
	}
	// End:0x3D0
	if(__NFUN_154__(PossibleMoves.Length, 0))
	{
		LastAttackState = 'None';
		PossibleMoves.Insert(0, 1);
		PossibleMoves[0] = 'Thinking';
	}
	// End:0x433
	if(false)
	{
		S = "Possible attacks:";
		i = 0;
		J0x3F4:

		// End:0x428 [Loop If]
		if(__NFUN_150__(i, PossibleMoves.Length))
		{
			S = __NFUN_168__(S, string(PossibleMoves[i]));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3F4;
		}
		dlog(S);
	}
	i = __NFUN_167__(PossibleMoves.Length);
	NextMove = PossibleMoves[i];
	// End:0x46C
	if(__NFUN_255__(FORCE_THIS_ATTACK, 'None'))
	{
		NextMove = FORCE_THIS_ATTACK;
	}
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("If", string(Pawn.Health)), "<"), string(__NFUN_171__(float(__NFUN_147__(SmashEventsMax, SmashEventsTriggered)), __NFUN_172__(MyPawn.HealthMax, float(__NFUN_146__(SmashEventsMax, 1)))))));
	// End:0x505
	if(__NFUN_176__(float(Pawn.Health), __NFUN_171__(float(__NFUN_147__(SmashEventsMax, SmashEventsTriggered)), __NFUN_172__(MyPawn.HealthMax, float(__NFUN_146__(SmashEventsMax, 1))))))
	{
		NextMove = 'PerformGroundPound';
	}
	// End:0x519
	if(DudeInSloMo())
	{
		NextMove = 'PerformBansheeScream';
	}
	LogAndGoto(NextMove,, "WhatToDoNext Random Attack");
	return;
}
