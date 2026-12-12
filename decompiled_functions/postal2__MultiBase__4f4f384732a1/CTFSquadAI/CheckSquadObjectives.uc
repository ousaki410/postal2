Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.CheckSquadObjectives'
function CheckSquadObjectives()
{
	local @NULL B;

	// End:0x2D
	if(__NFUN_114__(EnemyFlag.Holder, B.Pawn))
	{
		return OrdersForFlagCarrier(B);
	}
	// End:0x2C1
	if(__NFUN_129__(FriendlyFlag.bHome))
	{
		bSeeFlag = B.__NFUN_514__(FriendlyFlag.Position());
		// End:0x169
		if(bSeeFlag)
		{
			// End:0x93
			if(__NFUN_114__(FriendlyFlag.Holder, none))
			{
				// End:0x90
				if(GoPickupFlag(B))
				{
					return true;
				}				
			}
			else
			{
				SetEnemy(B, FriendlyFlag.Holder);
				// End:0x111
				if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastSeeFlagCarrier), float(6)))
				{
					LastSeeFlagCarrier = Level.TimeSeconds;
					B.SendMessage(none, 'Other', B.GetMessageIndex('ENEMYFLAGCARRIERHERE'), 10.0000000, 'Team');
				}
				B.GoalString = "Attack enemy flag carrier";
				// End:0x14F
				if(B.IsSniping())
				{
					return false;
				}
				return FindPathToObjective(B, FriendlyFlag.Holder);
			}
		}
		// End:0x245
		if(__NFUN_254__(GetOrders(), 'attack'))
		{
			// End:0x242
			if(__NFUN_132__(__NFUN_132__(bSeeFlag, __NFUN_119__(EnemyFlag.Holder, none)), __NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, FriendlyFlag.TakenTime), float(8)), __NFUN_129__(EnemyFlag.HomeBase.BotNearObjective(B)))))
			{
				B.GoalString = "Go after enemy holding flag rather than attacking";
				return FindPathToObjective(B, FriendlyFlag.Position());
			}			
		}
		else
		{
			// End:0x2C1
			if(__NFUN_130__(__NFUN_130__(__NFUN_114__(PlayerController(SquadLeader), none), __NFUN_129__(B.IsSniping())), __NFUN_114__(HoldSpot(B.GoalScript), none)))
			{
				B.GoalString = "Go find my flag";
				return FindPathToObjective(B, FriendlyFlag.Position());
			}
		}
	}
	// End:0x370
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(SquadObjective, EnemyFlag.HomeBase), __NFUN_119__(B.Enemy, none)), FriendlyFlag.HomeBase.BotNearObjective(B)))
	{
		B.SendMessage(none, 'Other', B.GetMessageIndex('Incoming'), 15.0000000, 'Team');
		B.GoalString = "Intercept incoming enemy!";
		return false;
	}
	// End:0x3E1
	if(__NFUN_114__(EnemyFlag.Holder, none))
	{
		// End:0x3DE
		if(EnemyFlag.HomeBase.BotNearObjective(B))
		{
			B.GoalString = "Near Flag base!";
			return FindPathToObjective(B, EnemyFlag.HomeBase);
		}		
	}
	else
	{
		FlagCarrier = EnemyFlag.Holder.Controller;
		// End:0x452
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(SquadLeader, FlagCarrier), IsOnSquad(FlagCarrier)), __NFUN_129__(SquadLeader.__NFUN_303__('PlayerController'))), __NFUN_119__(Bot(FlagCarrier), none)))
		{
			SetLeader(FlagCarrier);
		}
		// End:0x6B7
		if(__NFUN_132__(__NFUN_114__(SquadLeader, FlagCarrier), __NFUN_130__(__NFUN_255__(GetOrders(), 'Defend'), __NFUN_129__(SquadLeader.__NFUN_303__('PlayerController')))))
		{
			// End:0x4EA
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AIController(SquadLeader), none), __NFUN_119__(SquadLeader.MoveTarget, none)), SquadLeader.InLatentExecution(SquadLeader.503)))
			{
				FlagCarrierTarget = SquadLeader.MoveTarget;				
			}
			else
			{
				FlagCarrierTarget = SquadLeader.Pawn;
			}
			FindPathToObjective(B, FlagCarrierTarget);
			// End:0x662
			if(__NFUN_114__(B.MoveTarget, FlagCarrierTarget))
			{
				// End:0x587
				if(__NFUN_119__(B.Enemy, none))
				{
					B.GoalString = "Fight enemy while waiting for flag carrier";
					B.FightEnemy(false);
					return true;
				}
				// End:0x5F5
				if(__NFUN_129__(B.bInitLifeMessage))
				{
					B.bInitLifeMessage = true;
					B.SendMessage(EnemyFlag.Holder.PlayerReplicationInfo, 'Other', B.GetMessageIndex('GOTYOURBACK'), 10.0000000, 'Team');
				}
				// End:0x662
				if(__NFUN_130__(__NFUN_114__(FlagCarrierTarget, SquadLeader), __NFUN_217__(SquadLeader.Acceleration, vect(0.0000000, 0.0000000, 0.0000000))))
				{
					B.WanderOrCamp(true);
					B.GoalString = "Back up the flag carrier!";
					return true;
				}
			}
			B.GoalString = __NFUN_112__("Find the flag carrier - move to ", string(B.MoveTarget));
			return __NFUN_119__(B.MoveTarget, none);
		}
	}
	return super.CheckSquadObjectives(B);
	return;
}
