Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.Notify_AltFire'
function Notify_AltFire()
{
	local bool bEnhancedMode;

	bEnhancedMode = P2GameInfoSingle(Level.Game).VerifySeqTime();
	// End:0x54
	if(__NFUN_154__(CatOnGun, 1))
	{
		// End:0x4D
		if(__NFUN_153__(CatAmmoLeft, AltShotAmmoUse))
		{
			__NFUN_162__(CatAmmoLeft, AltShotAmmoUse);			
		}
		else
		{
			__NFUN_166__(CatAmmoLeft);
		}
	}
	// End:0xE0
	if(__NFUN_154__(CatOnGun, 1))
	{
		AltFireSound = CatFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(0.0300000, float(__NFUN_147__(StartShotsWithCat, CatAmmoLeft))));
		// End:0xDD
		if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
		{
			// End:0xD0
			if(__NFUN_154__(int(RepeatCatGun), 0))
			{
				SwapCatOff();
				ShootOffCat();
				CatOnGun = 0;				
			}
			else
			{
				CatAmmoLeft = 1;
				ShootOffCat();
			}
		}		
	}
	else
	{
		AltFireSound = default.AltFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand));
	}
	// End:0x12B
	if(AmmoType.bInstantHit)
	{
		TraceAltFire(TraceAccuracy, 0.0000000, 0.0000000);		
	}
	else
	{
		ProjectileAltFire();
	}
	bAltFiring = true;
	SetupMuzzleFlashEmitter();
	IncrementFlashCount();
	// End:0x16C
	if(bEnhancedMode)
	{
		P2AmmoInv(AmmoType).UseAmmoForShot(float(AltShotAmmoUse));		
	}
	else
	{
		__NFUN_136__(ReloadCount, byte(AltShotAmmoUse));
	}
	// End:0x224
	if(__NFUN_130__(__NFUN_119__(Instigator, none), Instigator.IsLocallyControlled()))
	{
		P = PlayerController(Instigator.Controller);
		// End:0x224
		if(__NFUN_119__(P, none))
		{
			// End:0x1E5
			if(__NFUN_181__(InstFlash, 0.0000000))
			{
				P.ClientInstantFlash(InstFlash, InstFog);
			}
			P.ShakeView(__NFUN_212__(ShakeRotMag, float(AltShotAmmoUse)), ShakeRotRate, ShakeRotTime, __NFUN_212__(ShakeOffsetMag, float(AltShotAmmoUse)), ShakeOffsetRate, ShakeOffsetTime);
		}
	}
	// End:0x284
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(AltFireSound, 3, 1.5000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(AltFireSound, 0, 1.5000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	return;
}
