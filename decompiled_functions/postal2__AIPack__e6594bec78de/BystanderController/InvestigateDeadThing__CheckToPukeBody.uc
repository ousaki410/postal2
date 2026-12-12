Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.InvestigateDeadThing.CheckToPukeBody'
function CheckToPukeBody()
{
	local byte StateChange;

	// End:0x48
	if(__NFUN_114__(OldAttacker, none))
	{
		CheckToPuke(1.0000000,, StateChange);
		// End:0x48
		if(__NFUN_154__(int(StateChange), 1))
		{
			DangerPos = InterestActor.Location;
			SetNextState('FleeFromDanger');
		}
	}
	return;
}
