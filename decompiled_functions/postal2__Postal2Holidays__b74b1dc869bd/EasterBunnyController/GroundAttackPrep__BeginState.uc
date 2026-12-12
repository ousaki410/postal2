Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GroundAttackPrep.BeginState'
function BeginState()
{
	local float PrepTime;

	LogDebug("Entered GroundAttackPrep state...");
	bAttacking = true;
	GroundAttackAnim = __NFUN_167__(2);
	Focus = PostalDude;
	// End:0x64
	if(bUseSuperAttacks)
	{
		PrepTime = GroundAttacks[1].PrepTime;		
	}
	else
	{
		PrepTime = GroundAttacks[0].PrepTime;
	}
	// End:0xA7
	if(__NFUN_176__(Level.TimeDilation, float(1)))
	{
		PrepTime = __NFUN_171__(PrepTime, Level.TimeDilation);
	}
	AddTimer(PrepTime, 'GroundPrepFinished', false);
	PlayAnimByDuration(GroundAttackPrepAnims[GroundAttackAnim], PrepTime, GroundAttackBlendTime);
	return;
}
