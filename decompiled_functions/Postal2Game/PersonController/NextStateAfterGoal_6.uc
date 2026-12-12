Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToTargetShy.NextStateAfterGoal'
function NextStateAfterGoal()
{
	MyPawn.StopAcc();
	// End:0x36
	if(__NFUN_178__(__NFUN_195__(), MyPawn.Curiosity))
	{
		MakeMoreAlert();
		__NFUN_113__('WatchThreateningPawn');
		return;		
	}
	else
	{
		// End:0x52
		if(CanSeePawn(InterestPawn, MyPawn))
		{
			__NFUN_113__('ShyToSafeDistance');
			return;
		}
	}
	__NFUN_113__(MyNextState, MyNextLabel);
	return;
}
