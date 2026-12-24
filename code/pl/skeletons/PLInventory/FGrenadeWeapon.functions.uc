// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.FGrenadeWeapon.Destroyed

simulated function Destroyed()
{
	super(CatableWeapon).Destroyed();
	// End:0x2F
	if(__NFUN_119__(FlashNade, none))
	{
		DetachFromBone(FlashNade);
		FlashNade.__NFUN_279__();
		FlashNade = none;
	}
	return;
}

// obj decompile PLInventory.FGrenadeWeapon.PostNetBeginPlay

simulated function PostNetBeginPlay()
{
	local @NULL PC;

	super(P2Weapon).PostNetBeginPlay();
	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x85
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		FlashNade = __NFUN_278__(Class'PLInventory.FGrenade');
		AttachToBone(FlashNade, 'Flash');		
	}
	else
	{
		// End:0xBA
		if(__NFUN_119__(Instigator, none))
		{
			// End:0xB3
			if(__NFUN_119__(Instigator.Mesh, none))
			{
				FlashNade.Destroyed();
			}
			FlashNade = none;
		}
	}
	return;
}

// obj decompile PLInventory.FGrenadeWeapon.ThrowGrenade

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
