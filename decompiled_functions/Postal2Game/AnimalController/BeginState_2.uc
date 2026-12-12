Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.WalkToTarget.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x2C
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	Pawn.SetWalking(true);
	__NFUN_299__(Pawn.Rotation);
	// End:0x66
	if(__NFUN_119__(EndGoal, none))
	{
		SetActorTarget(EndGoal);		
	}
	else
	{
		SetActorTargetPoint(endpoint);
	}
	StateCount = 0;
	return;
}
