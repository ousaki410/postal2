Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.StartClimbLadder'
function StartClimbLadder()
{
	// End:0x13
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	// End:0x47
	if(__NFUN_119__(Attacker, none))
	{
		SetNextState('ShootAtAttacker');
		SetEndGoal(Attacker, 70.0000000);
		GotoStateSave('ClimbingLadder');		
	}
	else
	{
		// End:0x7B
		if(__NFUN_119__(EndGoal, none))
		{
			SetNextState('Thinking');
			SetEndGoal(EndGoal, 70.0000000);
			GotoStateSave('ClimbingLadder');			
		}
		else
		{
			SetNextState('Thinking');
			SetEndPoint(endpoint, 70.0000000);
			GotoStateSave('ClimbingLadder');
		}
	}
	return;
}
