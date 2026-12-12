Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.LegMotionToTarget.EndState'
function EndState()
{
	ApproxGoal = none;
	LegMotionCaughtCount = 0;
	LegMotionCaughtMax = 0;
	bDontSetFocus = false;
	// End:0x3F
	if(__NFUN_129__(bPreserveMotionValues))
	{
		bStraightPath = false;
		SetNextState('None');		
	}
	else
	{
		bPreserveMotionValues = false;
	}
	return;
}
