Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmWeapon.Notify_ShootNapalm'
function Notify_ShootNapalm()
{
	local @NULL HitLocation;

	// End:0x1B5
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x1B5
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x109
			if(__NFUN_119__(P2Pawn(Instigator), none))
			{
				P2Pawn(Instigator).PeopleBurned = 0;
			}
			npro = __NFUN_278__(Class'Inventory.NapalmProjectile', Instigator,, StartTrace, AdjustedAim);
			// End:0x196
			if(__NFUN_119__(npro, none))
			{
				P2AmmoInv(AmmoType).UseAmmoForShot();
				npro.Instigator = Instigator;
				npro.SetupShot(__NFUN_129__(bAltFiring), __NFUN_129__(bAltFiring));
				npro.AddRelativeVelocity(Instigator.Velocity);
			}
			// End:0x1B5
			if(__NFUN_119__(HitActor, none))
			{
				HitActor.Bump(npro);
			}
		}
	}
	return;
}
