Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWBystanderController.PerfomBlockMelee'
function PerfomBlockMelee()
{
	local @NULL MeleeAttack;

	// End:0x23
	if(__NFUN_119__(P2Pawn(MeleeAttack), none))
	{
		usepawn = P2Pawn(MeleeAttack);		
	}
	else
	{
		// End:0x55
		if(__NFUN_119__(P2Pawn(MeleeAttack.Owner), none))
		{
			usepawn = P2Pawn(MeleeAttack.Owner);
		}
	}
	// End:0x75
	if(__NFUN_119__(Projectile(MeleeAttack), none))
	{
		useproj = Projectile(MeleeAttack);
	}
	// End:0x134
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_281__('BeingShocked')), __NFUN_129__(__NFUN_281__('DoPuking'))), __NFUN_129__(__NFUN_281__('DoKicking'))), __NFUN_129__(MyPawn.bWantsToDeathCrawl)), __NFUN_129__(MyPawn.bIsDeathCrawling)), __NFUN_119__(usepawn, none)))
	{
		// End:0x134
		if(__NFUN_129__(SameGang(usepawn)))
		{
			// End:0x134
			if(__NFUN_132__(__NFUN_129__(usepawn.bPlayer), __NFUN_129__(MyPawn.bPlayerIsFriend)))
			{
				SetAttacker(usepawn);
				Focus = MeleeAttack;
				GotoStateSave('BlockMelee');
			}
		}
	}
	return;
}
