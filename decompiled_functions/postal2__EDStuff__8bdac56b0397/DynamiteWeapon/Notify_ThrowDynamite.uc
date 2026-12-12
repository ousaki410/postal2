Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteWeapon.Notify_ThrowDynamite'
function Notify_ThrowDynamite()
{
	local @NULL HitLocation;

	// End:0x2DB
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
		// End:0x2DB
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x146
			if(bAltFiring)
			{
				dyn2 = __NFUN_278__(Class'EDStuff.DynamiteAltProjectile', Instigator,, StartTrace, AdjustedAim);				
			}
			else
			{
				dyn = __NFUN_278__(Class'EDStuff.DynamiteProjectile', Instigator,, StartTrace, AdjustedAim);
				ExploTime = __NFUN_175__(Class'EDStuff.DynamiteProjectile'.default.DetonateTime, SaveDetonateTime);
				dyn.SetupDynamite(ExploTime);
			}
			// End:0x237
			if(__NFUN_119__(dyn, none))
			{
				dyn.Instigator = Instigator;
				// End:0x1F0
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				dyn.SetupThrown(ChargeTime);
				P2AmmoInv(AmmoType).UseAmmoForShot();
				// End:0x237
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(dyn);
				}
			}
			// End:0x2DB
			if(__NFUN_119__(dyn2, none))
			{
				dyn2.Instigator = Instigator;
				// End:0x294
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				dyn2.SetupThrown(ChargeTime);
				P2AmmoInv(AmmoType).UseAmmoForShot();
				// End:0x2DB
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(dyn2);
				}
			}
		}
	}
	// End:0x329
	if(__NFUN_130__(__NFUN_119__(dyn, none), __NFUN_129__(bAltFiring)))
	{
		// End:0x329
		if(__NFUN_119__(P2Player(Instigator.Controller), none))
		{
			P2Player(Instigator.Controller).CommentOnWeaponThrow();
		}
	}
	// End:0x345
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
