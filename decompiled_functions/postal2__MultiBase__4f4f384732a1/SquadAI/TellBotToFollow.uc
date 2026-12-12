Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.TellBotToFollow'
function TellBotToFollow()
{
	local @NULL B;

	// End:0x30
	if(__NFUN_132__(__NFUN_114__(C, none), C.bDeleteMe))
	{
		PickNewLeader();
		C = SquadLeader;
	}
	// End:0x41
	if(__NFUN_114__(B, C))
	{
		return false;
	}
	B.GoalString = "Follow Leader";
	Leader = C.Pawn;
	// End:0x80
	if(__NFUN_114__(Leader, none))
	{
		return false;
	}
	// End:0x127
	if(CloseToLeader(B.Pawn))
	{
		// End:0xFC
		if(__NFUN_129__(B.bInitLifeMessage))
		{
			B.bInitLifeMessage = true;
			B.SendMessage(SquadLeader.PlayerReplicationInfo, 'Other', B.GetMessageIndex('GOTYOURBACK'), 10.0000000, 'Team');
		}
		// End:0x122
		if(__NFUN_114__(B.Enemy, none))
		{
			B.WanderOrCamp(true);
			return true;
		}
		return false;		
	}
	else
	{
		// End:0x143
		if(B.SetRouteToGoal(Leader))
		{
			return true;			
		}
		else
		{
			B.GoalString = "Can't reach leader";
			return false;
		}
	}
	return;
}
