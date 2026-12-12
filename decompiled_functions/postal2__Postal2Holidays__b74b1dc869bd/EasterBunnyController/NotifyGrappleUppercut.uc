Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyGrappleUppercut'
function NotifyGrappleUppercut()
{
	local float UppercutDamage;

	bGrappleInterp = false;
	// End:0x4A
	if(bUseSuperAttacks)
	{
		UppercutDamage = GrappleAttacks[1].UppercutDamage;
		UppercutFlyVel = GrappleAttacks[1].FlyVelocity;
		UppercutDamageType = GrappleAttacks[1].UppercutDamageType;		
	}
	else
	{
		UppercutDamage = GrappleAttacks[0].UppercutDamage;
		UppercutFlyVel = GrappleAttacks[0].FlyVelocity;
		UppercutDamageType = GrappleAttacks[0].UppercutDamageType;
	}
	SendPawnFlying(PostalDude, UppercutFlyVel);
	PostalDude.TakeDamage(int(UppercutDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), UppercutDamageType);
	// End:0xF4
	if(__NFUN_119__(GrappleHitSound, none))
	{
		PostalDude.__NFUN_264__(GrappleHitSound, 2, 1.0000000, false, 300.0000000);
	}
	PlayGrappleUppercutDialog();
	return;
}
