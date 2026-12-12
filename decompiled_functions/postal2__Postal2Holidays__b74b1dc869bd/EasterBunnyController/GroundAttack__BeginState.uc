Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GroundAttack.BeginState'
function BeginState()
{
	local float AttackTime;

	LogDebug("Entered GroundAttack state...");
	// End:0x43
	if(bUseSuperAttacks)
	{
		AttackTime = GroundAttacks[1].AttackTime;		
	}
	else
	{
		AttackTime = GroundAttacks[0].AttackTime;
	}
	// End:0x7E
	if(__NFUN_119__(GroundSwooshSound, none))
	{
		Pawn.__NFUN_264__(GroundSwooshSound, 2, 1.0000000, false, 300.0000000);
	}
	AddTimer(AttackTime, 'GroundAttackFinished', false);
	PlayAnimByDuration(GroundAttackAnims[GroundAttackAnim], AttackTime, GroundAttackBlendTime);
	return;
}
