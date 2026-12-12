Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WalkToInterest.InterimChecks'
function InterimChecks()
{
	local @NULL CheckQ;

	super.InterimChecks();
	__NFUN_165__(StateCount);
	// End:0x9D
	if(__NFUN_154__(StateCount, 2))
	{
		CheckQ = QPoint(CurrentInterestPoint);
		// End:0x96
		if(__NFUN_130__(__NFUN_119__(CheckQ, none), __NFUN_114__(EndGoal, none)))
		{
			newpoint = CheckQ.GetEndEntryPoint(self, MyPawn);
			// End:0x96
			if(__NFUN_218__(newpoint, endpoint))
			{
				endpoint = newpoint;
				SetActorTargetPoint(endpoint);
				bPreserveMotionValues = true;
				__NFUN_113__('WalkToInterest');
				BeginState();
			}
		}
		StateCount = 0;
	}
	return;
}
