Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTarget.BeginState'
function BeginState()
{
	local @NULL zerovec;

	super.BeginState();
	MyPawn.DropBoltons(MyPawn.Velocity);
	TimeToScream();
	// End:0x4F
	if(__NFUN_119__(CheckDoor, none))
	{
		CheckDoor.RemoveMe(MyPawn);
		CheckDoor = none;
	}
	// End:0x75
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	MyPawn.SetWalking(false);
	__NFUN_299__(MyPawn.Rotation);
	// End:0xAF
	if(__NFUN_119__(EndGoal, none))
	{
		SetActorTarget(EndGoal);		
	}
	else
	{
		// End:0xCC
		if(__NFUN_218__(endpoint, zerovec))
		{
			SetActorTargetPoint(endpoint);			
		}
		else
		{
			NextStateAfterGoal();
		}
	}
	RunStartPoint = MyPawn.Location;
	return;
}
