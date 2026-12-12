Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.WalkToTarget.InterimChecks'
function InterimChecks()
{
	super.InterimChecks();
	// End:0x3E
	if(ZPawn.bMissingLegParts)
	{
		ZPawn.ShouldDeathCrawl(true);
		ZPawn.ChangeAnimation();
		__NFUN_113__('PrepToCrawl');
	}
	// End:0xE4
	if(__NFUN_176__(__NFUN_195__(), ZPawn.MoanFreq))
	{
		// End:0x96
		if(ZPawn.bHasHead)
		{
			PrintDialogue("Moaning");
			Say(ZPawn.myDialog.lHmm, true, true);			
		}
		else
		{
			PrintDialogue("Gurgle.. moan");
			// End:0xE1
			if(__NFUN_177__(Say(ZPawn.myDialog.lSpitting, true, true), float(0)))
			{
				ZPawn.DoNeckGurgle();
			}
		}		
	}
	else
	{
		DoTourettes();
	}
	HandleStasisChange();
	return;
}
