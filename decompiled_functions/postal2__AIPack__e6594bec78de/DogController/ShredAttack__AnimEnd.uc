Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.ShredAttack.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xED
	if(__NFUN_154__(Channel, 0))
	{
		// End:0xB2
		if(__NFUN_130__(__NFUN_129__(Attacker.bDeleteMe), __NFUN_178__(Attacker.CollisionHeight, MyPawn.CollisionHeight)))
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
			// End:0xE2
			if(__NFUN_132__(__NFUN_151__(Attacker.Health, 0), __NFUN_177__(__NFUN_195__(), 0.3000000)))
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
