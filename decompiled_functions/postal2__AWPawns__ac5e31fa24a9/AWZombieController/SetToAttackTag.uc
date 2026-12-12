Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetToAttackTag'
function SetToAttackTag()
{
	local name AttackTag;

	AttackHim = FPSPawn(FindNearestActorByTag(AttackTag));
	// End:0x4B
	if(__NFUN_119__(AttackHim, none))
	{
		AttackThisNow(AttackHim);
		// End:0x4B
		if(__NFUN_129__(ZPawn.bStartMissingLegs))
		{
			SetNextState('AttackTarget');
		}
	}
	return;
}
