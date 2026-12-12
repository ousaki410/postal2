Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadWeapon.ThrowIt'
function ThrowIt()
{
	local float StartSpeed;

	// End:0x1EC
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x1EC
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			cowh = __NFUN_278__(Class'Inventory.CowHeadProjectile', Instigator,, StartTrace, AdjustedAim);
			// End:0x1EC
			if(__NFUN_119__(cowh, none))
			{
				P2AmmoInv(AmmoType).UseAmmoForShot();
				cowh.Instigator = Instigator;
				cowh.CalcStartVelocity(StartSpeed);
				cowh.AddRelativeVelocity(Instigator.Velocity);
				// End:0x1CD
				if(__NFUN_129__(bAltFiring))
				{
					// End:0x1CD
					if(__NFUN_119__(Instigator, none))
					{
						p2p = P2Player(Instigator.Controller);
						// End:0x1CD
						if(__NFUN_119__(p2p, none))
						{
							p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
						}
					}
				}
				// End:0x1EC
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(cowh);
				}
			}
		}
	}
	// End:0x208
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = true;
	}
	return;
}
