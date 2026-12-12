Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.ShredAttack.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xDF
	if(__NFUN_154__(Channel, 0))
	{
		// End:0xB2
		if(__NFUN_130__(__NFUN_129__(Attacker.bDeleteMe), __NFUN_178__(Attacker.CollisionHeight, Class'People.DogPawn'.default.CollisionHeight)))
		{
			Attacker.ChunkUp(Attacker.Health);
			SetAttacker(none);
			// End:0xA4
			if(__NFUN_130__(__NFUN_119__(PlayerAttackedMe, none), __NFUN_151__(PlayerAttackedMe.Health, 0)))
			{
				GoAfterPlayerAgain();				
			}
			else
			{
				GotoStateSave('Standing');
			}			
		}
		else
		{
			// End:0xD4
			if(__NFUN_151__(Attacker.Health, 0))
			{
				GotoStateSave('AttackTarget');				
			}
			else
			{
				GotoStateSave('Standing');
			}
		}
	}
	return;
}
