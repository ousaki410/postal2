Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttackPrep.BeginState'
function BeginState()
{
	local int i;

	LogDebug("Entered DashAttackPrep state...");
	bAttacking = true;
	DashAttackAnim = __NFUN_167__(2);
	Focus = PostalDude;
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	// End:0x8E
	if(bUseSuperAttacks)
	{
		PrepTime = DashAttacks[1].PrepTime;		
	}
	else
	{
		PrepTime = DashAttacks[0].PrepTime;
	}
	AddTimer(PrepTime, 'DashPrepFinished', false);
	PlayAnimByDuration(DashAttackPrepAnims[DashAttackAnim], PrepTime, DashAttackBlendTime);
	return;
}
