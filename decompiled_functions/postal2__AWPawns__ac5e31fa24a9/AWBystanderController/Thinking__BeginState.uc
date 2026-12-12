Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.Thinking.BeginState'
function BeginState()
{
	local byte StateChange;

	// End:0x21
	if(AWPerson(MyPawn).bMissingLimbs)
	{
		DoDeathCrawlAway(true);		
	}
	else
	{
		super.BeginState();
	}
	// End:0x49
	if(AWPerson(MyPawn).bLookForZombies)
	{
		LookForZombies(StateChange);
	}
	// End:0x83
	if(__NFUN_154__(int(StateChange), 0))
	{
		// End:0x83
		if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
		{
			GotoStateSave('ActAsTurret');
		}
	}
	return;
}
