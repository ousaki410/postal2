Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.InvestigateDeadThing.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xE2
	if(__NFUN_154__(Channel, 0))
	{
		// End:0xDB
		if(__NFUN_130__(__NFUN_119__(InterestActor, none), __NFUN_129__(InterestActor.bDeleteMe)))
		{
			// End:0x80
			if(__NFUN_119__(Pawn(InterestActor), none))
			{
				Pawn(InterestActor).ChunkUp(-1);
				MyPawn.AddHealth(150.0000000);				
			}
			else
			{
				// End:0xBB
				if(__NFUN_119__(Head(InterestActor), none))
				{
					InterestActor.EncroachedBy(Pawn);
					MyPawn.AddHealth(50.0000000);					
				}
				else
				{
					InterestActor.__NFUN_279__();
					MyPawn.AddHealth(50.0000000);
				}
			}
		}
		__NFUN_113__('Thinking');
	}
	return;
}
