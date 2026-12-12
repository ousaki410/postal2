Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeWeapon.ThrowGrenade'
function ThrowGrenade()
{
	local @NULL HitLocation;

	// End:0x275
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
		// End:0x275
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x153
			if(__NFUN_129__(bAltFiring))
			{
				gren = __NFUN_278__(Class'Inventory.GrenadeProjectile', Instigator,, StartTrace, AdjustedAim);				
			}
			else
			{
				gren = __NFUN_278__(Class'Inventory.GrenadeAltProjectile', Instigator,, StartTrace, AdjustedAim);
			}
			// End:0x275
			if(__NFUN_119__(gren, none))
			{
				gren.Instigator = Instigator;
				// End:0x1CE
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				gren.SetupThrown(ChargeTime);
				P2AmmoInv(AmmoType).UseAmmoForShot();
				// End:0x215
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(gren);
				}
				// End:0x275
				if(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer), __NFUN_129__(bAltFiring)))
				{
					gren.bDoSplit = true;
				}
			}
		}
	}
	// End:0x2C3
	if(__NFUN_130__(__NFUN_119__(gren, none), __NFUN_129__(bAltFiring)))
	{
		// End:0x2C3
		if(__NFUN_119__(P2Player(Instigator.Controller), none))
		{
			P2Player(Instigator.Controller).CommentOnWeaponThrow();
		}
	}
	// End:0x2DF
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
