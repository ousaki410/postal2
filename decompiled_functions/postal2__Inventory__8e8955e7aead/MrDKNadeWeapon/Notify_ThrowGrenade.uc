Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeWeapon.Notify_ThrowGrenade'
function Notify_ThrowGrenade()
{
	local @NULL HitLocation;

	// End:0x208
	if(__NFUN_130__(__NFUN_119__(P2AmmoInv(AmmoType), none), AmmoType.HasAmmo()))
	{
		CalcAIChargeTime();
		// End:0x4C
		if(bAltFiring)
		{
			ChargeTime = 0.0000000;
			FireOffset = AltFireOffset;			
		}
		else
		{
			FireOffset = default.FireOffset;
		}
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x208
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x146
			if(bAltFiring)
			{
				molot = __NFUN_278__(Class'Inventory.MrDKNadeAltProjectile', Instigator,, StartTrace, AdjustedAim);				
			}
			else
			{
				molot = __NFUN_278__(Class'Inventory.MrDKNadeProjectile', Instigator,, StartTrace, AdjustedAim);
			}
			// End:0x208
			if(__NFUN_119__(molot, none))
			{
				molot.Instigator = Instigator;
				// End:0x1C1
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				molot.SetupThrown(ChargeTime);
				P2AmmoInv(AmmoType).UseAmmoForShot();
				// End:0x208
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(molot);
				}
			}
		}
	}
	// End:0x224
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
