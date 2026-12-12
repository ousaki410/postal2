Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WalkToInterestPawn.InterimChecks'
function InterimChecks()
{
	// End:0x8D
	if(__NFUN_119__(EndGoal, none))
	{
		// End:0x50
		if(CanSeeAnyPart(MyPawn, P2Pawn(EndGoal)))
		{
			LastAttackerPos = EndGoal.Location;
			LastAttackerDir = Vector(EndGoal.Rotation);			
		}
		else
		{
			EndGoal = none;
			endpoint = LastAttackerPos;
			SetNextState('LookAroundForTrouble');
			SetActorTargetPoint(endpoint);
			bPreserveMotionValues = true;
			__NFUN_113__('WalkToInterestPawn');
			BeginState();
		}
	}
	return;
}
