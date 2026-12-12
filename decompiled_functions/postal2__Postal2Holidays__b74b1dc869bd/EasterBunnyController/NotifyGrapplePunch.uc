Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyGrapplePunch'
function NotifyGrapplePunch()
{
	local int PunchPitch;

	// End:0x54
	if(bUseSuperAttacks)
	{
		PunchPitch = GrappleAttacks[1].PunchViewPitch;
		PunchYaw = GrappleAttacks[1].PunchViewYaw;
		PunchDamage = GrappleAttacks[1].PunchDamage;
		PunchDamageType = GrappleAttacks[1].PunchDamageType;		
	}
	else
	{
		PunchPitch = GrappleAttacks[0].PunchViewPitch;
		PunchYaw = GrappleAttacks[0].PunchViewYaw;
		PunchDamage = GrappleAttacks[0].PunchDamage;
		PunchDamageType = GrappleAttacks[0].PunchDamageType;
	}
	PostalDude.TakeDamage(int(PunchDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), PunchDamageType);
	// End:0x100
	if(__NFUN_119__(GrappleHitSound, none))
	{
		PostalDude.__NFUN_264__(GrappleHitSound, 2, 1.0000000, false, 300.0000000);
	}
	// End:0x184
	if(__NFUN_119__(PostalDude.Controller, none))
	{
		PunchRotation = PostalDude.Controller.Rotation;
		__NFUN_161__(PunchRotation.Pitch, __NFUN_167__(PunchPitch));
		__NFUN_161__(PunchRotation.Yaw, __NFUN_167__(PunchYaw));
		__NFUN_162__(PunchRotation.Yaw, __NFUN_167__(PunchYaw));
		PostalDude.Controller.__NFUN_299__(PunchRotation);
	}
	return;
}
