Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.LaunchGrenade'
function LaunchGrenade()
{
	local bool bHandGrenade;

	// End:0x253
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0xE2
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_132__(HitActor.bStatic, HitActor.bWorldGeometry)))
		{
			return;
		}
		// End:0x107
		if(__NFUN_154__(CatOnGun, 1))
		{
			SpawnCatRocket(Instigator, StartTrace, Rotator(X));			
		}
		else
		{
			grn = __NFUN_278__(Class'EDStuff.GrenadeLauncherProjectile', Instigator,, StartTrace, AdjustedAim);
		}
		// End:0x135
		if(__NFUN_114__(grn, none))
		{
			return;			
		}
		else
		{
			// End:0x181
			if(__NFUN_129__(PersonPawn(Instigator).bPlayer))
			{
				// End:0x181
				if(__NFUN_130__(__NFUN_119__(PersonPawn(Instigator), none), __NFUN_129__(PersonPawn(Instigator).bAdvancedFiring)))
				{
					bAltFiring = true;
				}
			}
			grn.SetupShot(bHandGrenade, bAltFiring, PersonPawn(Instigator).bPlayer);
			// End:0x1E9
			if(bHandGrenade)
			{
				GrenadeRotation = grn.Rotation;
				grn.SetRelativeRotation(__NFUN_316__(GrenadeRotation, default.GrenadeRotation));
			}
		}
		P2AmmoInv(AmmoType).UseAmmoForShot();
		markerpos = Instigator.Location;
		// End:0x253
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
		}
	}
	return;
}
