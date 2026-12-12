Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.CheckSquadObjectives'
function CheckSquadObjectives()
{
	local @NULL B;

	// End:0x5C
	if(__NFUN_130__(NeedWeapon(B), B.FindInventoryGoal(0.0000000)))
	{
		B.GoalString = "Need weapon or ammo";
		B.SetAttractionState();
		return true;
	}
	// End:0xEA
	if(__NFUN_119__(PlayerController(SquadLeader), none))
	{
		// End:0xEA
		if(__NFUN_114__(HoldSpot(B.GoalScript), none))
		{
			PickedObjective = Team.AI.GetPriorityAttackObjective();
			// End:0xD9
			if(__NFUN_130__(__NFUN_119__(PickedObjective, none), B.__NFUN_514__(PickedObjective)))
			{
				return PickedObjective.TellBotHowToDisable(B);
			}
			return TellBotToFollow(B, SquadLeader);
		}
	}
	// End:0x17D
	if(__NFUN_119__(B.GoalScript, none))
	{
		DesiredPosition = B.GoalScript.GetMoveTarget();
		bInPosition = B.Pawn.ReachedDestination(DesiredPosition);
		// End:0x17A
		if(__NFUN_130__(__NFUN_130__(bInPosition, B.GoalScript.bRoamingScript), __NFUN_254__(GetOrders(), 'Freelance')))
		{
			return false;
		}		
	}
	else
	{
		// End:0x19C
		if(__NFUN_114__(SquadObjective, none))
		{
			return TellBotToFollow(B, SquadLeader);			
		}
		else
		{
			// End:0x1B1
			if(__NFUN_254__(GetOrders(), 'Freelance'))
			{
				return false;				
			}
			else
			{
				// End:0x24A
				if(__NFUN_155__(int(SquadObjective.DefenderTeamIndex), Team.TeamIndex))
				{
					// End:0x213
					if(SquadObjective.bDisabled)
					{
						B.GoalString = "Objective already disabled";
						return false;
					}
					B.GoalString = "Disable Objective";
					return SquadObjective.TellBotHowToDisable(B);
				}
				DesiredPosition = SquadObjective;
				bInPosition = SquadObjective.BotNearObjective(B);
			}
		}
	}
	// End:0x314
	if(__NFUN_119__(B.Enemy, none))
	{
		// End:0x2DE
		if(__NFUN_130__(__NFUN_119__(B.GoalScript, none), B.GoalScript.bRoamingScript))
		{
			B.GoalString = "Attack enemy freely";
			return false;			
		}
		else
		{
			B.GoalString = "Attack enemy freely";
			B.FightEnemy(false);
			return true;
		}
	}
	// End:0x3E3
	if(bInPosition)
	{
		B.GoalString = __NFUN_112__("Near ", string(DesiredPosition));
		// End:0x394
		if(__NFUN_129__(B.bInitLifeMessage))
		{
			B.bInitLifeMessage = true;
			B.SendMessage(none, 'Other', B.GetMessageIndex('INPOSITION'), 10.0000000, 'Team');
		}
		// End:0x3D1
		if(__NFUN_119__(B.GoalScript, none))
		{
			B.GoalScript.TakeOver(B.Pawn);			
		}
		else
		{
			B.WanderOrCamp(true);
		}
		return true;
	}
	B.GoalString = __NFUN_112__("Follow path to ", string(DesiredPosition));
	// End:0x428
	if(B.SetRouteToGoal(DesiredPosition))
	{
		return true;		
	}
	else
	{
		B.GoalString = __NFUN_112__("No path to ", string(DesiredPosition));
		return false;
	}
	return;
}
