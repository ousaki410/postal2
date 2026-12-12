Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.Feeding.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x4E
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x48
		if(__NFUN_176__(__NFUN_195__(), AWCowPawn(MyPawn).FeedFreq))
		{
			__NFUN_113__('Feeding', 'DoFeed');			
		}
		else
		{
			GotoNextState();
		}
	}
	return;
}
