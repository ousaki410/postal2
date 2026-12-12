Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.FGrenadeWeapon.ThrowGrenade'
function ThrowGrenade()
{
	local @NULL HitLocation;

	// End:0x223
	if(__NFUN_130__(__NFUN_119__(P2AmmoInv(AmmoType), none), AmmoType.HasAmmo()))
	{
		CalcAIChargeTime();
		FireOffset = AltFireOffset;
		// End:0x57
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
		// End:0x223
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x153
			if(__NFUN_129__(bAltFiring))
			{
				gren = __NFUN_278__(Class'PLInventory.FGrenadeProjectile', Instigator,, StartTrace, AdjustedAim);				
			}
			else
			{
				gren = __NFUN_278__(Class'PLInventory.FGrenadeAltProjectile', Instigator,, StartTrace, AdjustedAim);
			}
			// End:0x223
			if(__NFUN_119__(gren, none))
			{
				gren.Instigator = Instigator;
				// End:0x1CE
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				gren.SetupThrown(ChargeTime);
				// End:0x223
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(gren);
					gren.ProcessTouch(HitActor, gren.Location);
				}
			}
		}
	}
	// End:0x23F
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
