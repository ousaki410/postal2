Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.WalkToSuspect.CheckForAttackerMoved'
function CheckForAttackerMoved()
{
	local byte StateChange;

	// End:0x4D
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(endpoint, Attacker.Location)), float(400)))
	{
		GetMoreAngry(MyPawn.Temper);
		GotoStateSave(GetAggressiveState());
		StateChange = 1;
		return;
	}
	return;
}
