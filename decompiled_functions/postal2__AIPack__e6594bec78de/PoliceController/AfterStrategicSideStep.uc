Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.AfterStrategicSideStep'
function AfterStrategicSideStep()
{
	local @NULL checkpoint;

	bDontSetFocus = true;
	SetEndPoint(checkpoint, 70.0000000);
	// End:0x3A
	if(__NFUN_119__(Attacker, none))
	{
		DangerPos = Attacker.Location;		
	}
	else
	{
		DangerPos = Location;
	}
	// End:0x58
	if(__NFUN_281__('LegMotionToTarget'))
	{
		bPreserveMotionValues = true;
	}
	SetNextState('PrepRunToInvestigate');
	bStraightPath = UseStraightPath();
	GotoStateSave('RunToTargetIgnoreAll');
	return;
}
