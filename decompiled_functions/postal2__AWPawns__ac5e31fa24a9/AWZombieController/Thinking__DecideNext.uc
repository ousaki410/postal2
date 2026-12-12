Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.Thinking.DecideNext'
function DecideNext()
{
	local byte StateChange;

	// End:0x1D
	if(ZPawn.bFloating)
	{
		FindGroundAgain(StateChange);
	}
	// End:0xB1
	if(__NFUN_154__(int(StateChange), 0))
	{
		// End:0xA4
		if(__NFUN_130__(ZPawn.bMissingLegParts, __NFUN_129__(ZPawn.bFloating)))
		{
			// End:0x97
			if(__NFUN_130__(__NFUN_129__(ZPawn.bIsDeathCrawling), __NFUN_129__(ZPawn.bWantsToDeathCrawl)))
			{
				SetNextState('CrawlToTarget');
				GotoStateSave('PrepToCrawl');
				return;				
			}
			else
			{
				GotoStateSave('CrawlToTarget');
				return;
			}
		}
		GotoStateSave('WalkToTarget');
		return;
	}
	return;
}
