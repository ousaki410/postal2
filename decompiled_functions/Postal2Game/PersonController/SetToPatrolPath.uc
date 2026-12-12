Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetToPatrolPath'
function SetToPatrolPath()
{
	// End:0x61
	if(__NFUN_154__(MyPawn.PatrolNodes.Length, 0))
	{
		__NFUN_232__(__NFUN_168__(__NFUN_168__("================= I'M ON PATROL AND I HAVE NO PATROL NODES", string(self)), string(MyPawn)));
	}
	// End:0xD3
	if(__NFUN_151__(MyPawn.PatrolNodes.Length, 0))
	{
		// End:0xA8
		if(__NFUN_151__(MyPawn.PatrolI, MyPawn.PatrolNodes.Length))
		{
			MyPawn.PatrolI = 0;
		}
		SetEndGoal(MyPawn.PatrolNodes[MyPawn.PatrolI], 70.0000000);		
	}
	else
	{
		PickRandomDest();
	}
	// End:0xEC
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('PatrolToTarget');
	return;
}
