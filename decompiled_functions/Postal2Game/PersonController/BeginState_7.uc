Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToInterest.BeginState'
function BeginState()
{
	local @NULL CheckQ;

	// End:0x78
	if(__NFUN_155__(int(QLineStatus), int(1)))
	{
		CheckQ = QPoint(CurrentInterestPoint);
		// End:0x78
		if(__NFUN_130__(__NFUN_119__(CheckQ, none), __NFUN_114__(EndGoal, none)))
		{
			newpoint = CheckQ.GetEndEntryPoint(self, MyPawn);
			// End:0x78
			if(__NFUN_218__(newpoint, endpoint))
			{
				endpoint = newpoint;
				SetActorTargetPoint(endpoint);
			}
		}
	}
	super.BeginState();
	return;
}
