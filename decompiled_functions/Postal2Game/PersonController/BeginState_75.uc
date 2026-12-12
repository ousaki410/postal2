Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DeathCrawlFromAttacker.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x2C
	if(__NFUN_254__(MyNextState, 'None'))
	{
		PrintStateError(" no mynextstate");
	}
	MyPawn.StopAcc();
	__NFUN_299__(MyPawn.Rotation);
	Focus = none;
	// End:0x6C
	if(__NFUN_119__(EndGoal, none))
	{
		SetActorTarget(EndGoal);		
	}
	else
	{
		SetActorTargetPoint(endpoint);
	}
	ScreamState = 0;
	StartSound();
	// End:0xA2
	if(MyPawn.bMissingLimbs)
	{
		SetNextState('DeathCrawlFromAttacker');
	}
	return;
}
