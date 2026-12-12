Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WatchAttackerHighUp.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x21
	if(__NFUN_129__(MyPawn.bTeamLeader))
	{
		__NFUN_165__(StateCount);
	}
	// End:0x3E
	if(Attacker.bPlayer)
	{
		bImportantDialog = true;		
	}
	else
	{
		bImportantDialog = false;
	}
	return;
}
