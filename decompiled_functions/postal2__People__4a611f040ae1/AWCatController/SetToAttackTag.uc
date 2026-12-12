Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.SetToAttackTag'
function SetToAttackTag()
{
	local name AttackTag;

	AttackHim = FPSPawn(FindNearestActorByTag(AttackTag));
	// End:0x45
	if(__NFUN_119__(AttackHim, none))
	{
		SetAttacker(AttackHim);
		OldAttachPawn = AttackHim;
		DervishThisPawn(AttackHim);		
	}
	else
	{
		TurnOnDervish();
	}
	return;
}
