Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetToPatrolPath'
function SetToPatrolPath()
{
	// End:0x72
	if(__NFUN_151__(ZPawn.PatrolNodes.Length, 0))
	{
		// End:0x47
		if(__NFUN_151__(ZPawn.PatrolI, ZPawn.PatrolNodes.Length))
		{
			ZPawn.PatrolI = 0;
		}
		SetEndGoal(ZPawn.PatrolNodes[ZPawn.PatrolI], 70.0000000);		
	}
	else
	{
		PickRandomDest();
	}
	// End:0x8B
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('PatrolToTarget');
	return;
}
