Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleAttackPrep.BeginState'
function BeginState()
{
	local float PrepTime;

	LogDebug("Entered GrappleAttackPrep state...");
	GrappleDamageTaken = 0.0000000;
	bCanUseGrappleAttack = false;
	bAttacking = true;
	Focus = PostalDude;
	// End:0x6E
	if(bUseSuperAttacks)
	{
		PrepTime = GrappleAttacks[1].PrepTime;		
	}
	else
	{
		PrepTime = GrappleAttacks[0].PrepTime;
	}
	AddTimer(PrepTime, 'GrappleAttackPrepFinished', false);
	AddTimer(GrappleReuseTime, 'EnableGrapple', false);
	PlayAnimByDuration(GrapplePrepAnim, PrepTime, GrappleBlendTime);
	return;
}
