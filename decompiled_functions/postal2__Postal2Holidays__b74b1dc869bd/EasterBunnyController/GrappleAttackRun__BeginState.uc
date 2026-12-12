Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleAttackRun.BeginState'
function BeginState()
{
	LogDebug("Entered GrapplAttackRun state...");
	bGrappleAttack = true;
	bAttackConnected = false;
	// End:0x5F
	if(bUseSuperAttacks)
	{
		Pawn.GroundSpeed = GrappleAttacks[1].RunSpeed;		
	}
	else
	{
		Pawn.GroundSpeed = GrappleAttacks[0].RunSpeed;
	}
	EasterBunny.SetAnimRunning();
	Focus = PostalDude;
	AddTimer(GrappleUpdateInterval, 'GrappleUpdate', true);
	return;
}
