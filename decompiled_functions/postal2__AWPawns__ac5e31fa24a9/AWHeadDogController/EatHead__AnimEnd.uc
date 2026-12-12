Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadDogController.EatHead.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x93
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x4C
		if(__NFUN_132__(__NFUN_114__(HeadToEat, none), HeadToEat.bDeleteMe))
		{
			GotoStateSave('Thinking');			
		}
		else
		{
			HeadToEat.TakeDamage(1, MyPawn, HeadToEat.Location, vect(0.0000000, 0.0000000, 1.0000000), EatHeadDamage);
			SetAttacker(none);
			GotoStateSave('Thinking');
		}
	}
	return;
}
