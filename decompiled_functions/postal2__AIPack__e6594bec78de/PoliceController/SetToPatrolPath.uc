Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.SetToPatrolPath'
function SetToPatrolPath()
{
	super.SetToPatrolPath();
	// End:0x1A
	if(bPatrolJail)
	{
		SetNextState('PatrolJailToTarget');
	}
	// End:0x82
	if(__NFUN_154__(MyPawn.PatrolNodes.Length, 0))
	{
		__NFUN_232__(__NFUN_168__(__NFUN_168__("================= I'M A PATROL OFFICER AND I HAVE NO PATROL NODES", string(self)), string(MyPawn)));
	}
	return;
}
