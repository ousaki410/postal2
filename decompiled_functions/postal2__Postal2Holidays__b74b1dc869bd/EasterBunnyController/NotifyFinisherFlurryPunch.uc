Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyFinisherFlurryPunch'
function NotifyFinisherFlurryPunch()
{
	local @NULL PunchRotation;

	PostalDude.TakeDamage(int(FinisherAttack.FlurryPunchDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), FinisherAttack.FlurryPunchDamageType);
	// End:0x6E
	if(__NFUN_119__(FinisherHitSound, none))
	{
		PostalDude.__NFUN_264__(FinisherHitSound, 0, 1.0000000, false, 300.0000000);
	}
	// End:0x101
	if(__NFUN_119__(PostalDude.Controller, none))
	{
		PunchRotation = PostalDude.Controller.Rotation;
		__NFUN_161__(PunchRotation.Pitch, __NFUN_167__(FinisherAttack.FlurryViewPitch));
		__NFUN_161__(PunchRotation.Yaw, __NFUN_167__(FinisherAttack.FlurryViewYaw));
		__NFUN_162__(PunchRotation.Yaw, __NFUN_167__(FinisherAttack.FlurryViewYaw));
		PostalDude.Controller.__NFUN_299__(PunchRotation);
	}
	return;
}
