Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.WalkToTarget.InterimChecks'
function InterimChecks()
{
	super.InterimChecks();
	// End:0x48
	if(__NFUN_176__(__NFUN_195__(), MoanFreq))
	{
		PrintDialogue("Moaning");
		Say(AWCowBossPawn(MyPawn).myDialog.lHmm, true, true);		
	}
	else
	{
		// End:0x89
		if(__NFUN_176__(__NFUN_195__(), TouretteFreq))
		{
			PrintDialogue("tourettes");
			Say(AWCowBossPawn(MyPawn).myDialog.lGenericAnswer, true, true);
		}
	}
	HandleStasisChange();
	return;
}
