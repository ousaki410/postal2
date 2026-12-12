Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueWeapon.Notify_ShootPlague'
function Notify_ShootPlague()
{
	local @NULL HitLocation;

	// End:0x278
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x278
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			perc = PersonController(Instigator.Controller);
			// End:0x143
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(perc, none), __NFUN_119__(perc.MyPawn, none)), perc.MyPawn.bAdvancedFiring))
			{
				bAltFiring = true;
			}
			// End:0x16F
			if(__NFUN_129__(bAltFiring))
			{
				ppro = __NFUN_278__(Class'Inventory.PlagueProjectile', Instigator,, StartTrace, AdjustedAim);				
			}
			else
			{
				ppro = __NFUN_278__(Class'Inventory.PlagueBounceProjectile', Instigator,, StartTrace, AdjustedAim);
			}
			// End:0x259
			if(__NFUN_119__(ppro, none))
			{
				P2AmmoInv(AmmoType).UseAmmoForShot();
				ChargeTime = 30.0000000;
				ppro.Instigator = Instigator;
				// End:0x209
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				ppro.SetupShot(ChargeTime);
				ppro.AddRelativeVelocity(Instigator.Velocity);
				// End:0x259
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(ppro);
				}
			}
			// End:0x278
			if(__NFUN_119__(HitActor, none))
			{
				HitActor.Bump(ppro);
			}
		}
	}
	return;
}
