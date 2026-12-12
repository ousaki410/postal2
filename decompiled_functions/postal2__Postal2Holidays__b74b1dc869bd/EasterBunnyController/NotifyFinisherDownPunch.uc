Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyFinisherDownPunch'
function NotifyFinisherDownPunch()
{
	bFinisherInterp = false;
	// End:0x71
	if(__NFUN_155__(int(PostalDude.Physics), int(14)))
	{
		PostalDude.__NFUN_3970__(2);
		PostalDude.Velocity = __NFUN_213__(FinisherAttack.FlyVelocity, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, FinisherAttack.FlyDir));
	}
	PostalDude.TakeDamage(int(FinisherAttack.DownPunchDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), FinisherAttack.DownPunchDamageType);
	// End:0xDF
	if(__NFUN_119__(FinisherHitSound, none))
	{
		PostalDude.__NFUN_264__(FinisherHitSound, 2, 1.0000000, false, 300.0000000);
	}
	return;
}
