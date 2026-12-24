// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.LeverActionShotgunWeapon.AltFire

simulated function AltFire()
{
	local float Value;

	// End:0x68
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		super(P2Weapon).AltFire(Value);
	}
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.GetHints

function GetHints()
{
	local string str1;

	// End:0x80
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bShowHints, bAllowHints), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		str1 = HudHint1;
		return true;
	}
	return false;
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.Notify_PlayLeverSound

function Notify_PlayLeverSound()
{
	PlayOwnedSound(LeverSound, 3, 1.0000000);
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.PlayAltFiring

simulated function PlayAltFiring()
{
	PlayFiring();
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.ServerAltFire

function ServerAltFire()
{
	TurnOffHint();
	super(P2Weapon).ServerAltFire();
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.TraceAltFire

function TraceAltFire()
{
	local float Accuracy;

	P2AmmoInv(AmmoType).UseAmmoForShot();
	Owner.__NFUN_512__(1.0000000);
	// End:0x37
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	// End:0x9C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		bDoEnhanced = true;
	}
	i = 0;
	J0xA3:

	// End:0x5B7 [Loop If]
	if(__NFUN_150__(i, ShotCountMaxForNotify))
	{
		// End:0xCD
		if(__NFUN_154__(i, 0))
		{
			bAllowAimAssist = default.bAllowAimAssist;			
		}
		else
		{
			bAllowAimAssist = false;
		}
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
		X = Vector(AdjustedAim);
		__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
		EndTracePerfect = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
		Other = __NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
		// End:0x2DE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bAllowAimAssist, __NFUN_132__(__NFUN_114__(Other, none), Other.bStatic)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_176__(Level.Game.AutoAim, float(1))), __NFUN_119__(Owner, none)), __NFUN_119__(Pawn(Owner), none)), __NFUN_119__(Pawn(Owner).Controller, none)), Pawn(Owner).Controller.bIsPlayer))
		{
			AimAssistHit = GetAssistedAimTarget(StartTrace, TraceDist);
			// End:0x2DE
			if(__NFUN_119__(AimAssistHit, none))
			{
				Other = AimAssistHit;
			}
		}
		AmmoType.ProcessTraceHit(self, Other, LastHitLocation, HitNormal, X, Y, Z);
		// End:0x359
		if(bDoEnhanced)
		{
			Other.TakeDamage(int(AltDamageAmount), Pawn(Owner), LastHitLocation, __NFUN_213__(P2AmmoInv(AmmoType).MomentumHitMag, X), AltDamageTypeInflicted);
		}
		__NFUN_165__(ShotCount);
		// End:0x40B
		if(P2GameInfo(Level.Game).bShowTracers)
		{
			usev = __NFUN_216__(LastHitLocation, StartTrace);
			// End:0x40B
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(LastHitLocation, StartTrace), float(2)));
				bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
			}
		}
		// End:0x45D
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
		{
			P2Player(Instigator.Controller).Enemy = FPSPawn(Other);
		}
		// End:0x5AD
		if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
		{
			__NFUN_162__(ShotCount, ShotCountMaxForNotify);
			markerpos = Instigator.Location;
			markerpos2 = LastHitLocation;
			secondary = true;
			// End:0x500
			if(__NFUN_119__(ShotMarkerMade, none))
			{
				ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), ShotMarkerMade.default.CollisionRadius, markerpos);
			}
			// End:0x560
			if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
			{
				PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);
				// [Explicit Continue]
				goto J0x5AD;
			}
			// End:0x5AD
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(Instigator), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
		J0x5AD:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA3;
	}
	return;
}

// obj decompile PLInventory.LeverActionShotgunWeapon.TraceFire

function TraceFire()
{
	local float Accuracy;

	P2AmmoInv(AmmoType).UseAmmoForShot();
	// End:0x26
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	i = 0;
	J0x2D:

	// End:0x7E [Loop If]
	if(__NFUN_150__(i, ShotCountMaxForNotify))
	{
		// End:0x57
		if(__NFUN_154__(i, 0))
		{
			bAllowAimAssist = default.bAllowAimAssist;			
		}
		else
		{
			bAllowAimAssist = false;
		}
		super(P2Weapon).TraceFire(Accuracy, YOffset, ZOffset);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
