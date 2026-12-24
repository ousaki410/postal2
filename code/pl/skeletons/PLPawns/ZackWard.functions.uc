// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ZackWard.AddDefaultInventory

function AddDefaultInventory()
{
	local bool bGotDefault;

	bGotDefault = bGotDefaultInventory;
	super(AWPerson).AddDefaultInventory();
	// End:0x86
	if(__NFUN_129__(bGotDefault))
	{
		// End:0x86
		if(P2GameInfo(Level.Game).InLiebermode())
		{
			CreateInventory(LieberModeWeapon);
			PawnInitialState = 1;
			Controller.ClientSetWeapon(Class'Inventory.HandsWeapon');
			Controller.__NFUN_279__();
			Controller = none;
			Controller = __NFUN_278__(Class'AIPack.BystanderController');
		}
	}
	Controller.ClientSetWeapon(Class'Inventory.HandsWeapon');
	return;
}

// obj decompile PLPawns.ZackWard.AttachGrenadeBolton

function AttachGrenadeBolton()
{
	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(__NFUN_255__(GrenadeBoltonBone, 'None'), __NFUN_255__(GrenadeBoltonBone, 'None')), __NFUN_119__(GrenadeStaticMesh, none)))
	{
		GrenadeBolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
		// End:0xA3
		if(__NFUN_119__(GrenadeBolton, none))
		{
			GrenadeBolton.SetDrawType(8);
			GrenadeBolton.SetStaticMesh(GrenadeStaticMesh);
			GrenadeBolton.SetRelativeRotation(GrenadeRelativeRotation);
			GrenadeBolton.SetRelativeLocation(GrenadeRelativeLocation);
			AttachToBone(GrenadeBolton, GrenadeBoltonBone);
		}
	}
	return;
}

// obj decompile PLPawns.ZackWard.AttachMolotovBolton

function AttachMolotovBolton()
{
	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(__NFUN_255__(GrenadeBoltonBone, 'None'), __NFUN_255__(GrenadeBoltonBone, 'None')), __NFUN_119__(MolotovStaticMesh, none)))
	{
		GrenadeBolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
		// End:0xA3
		if(__NFUN_119__(GrenadeBolton, none))
		{
			GrenadeBolton.SetDrawType(8);
			GrenadeBolton.SetStaticMesh(MolotovStaticMesh);
			GrenadeBolton.SetRelativeRotation(MolotovRelativeRotation);
			GrenadeBolton.SetRelativeLocation(MolotovRelativeLocation);
			AttachToBone(GrenadeBolton, GrenadeBoltonBone);
		}
	}
	return;
}

// obj decompile PLPawns.ZackWard.DetachGrenadeBolton

function DetachGrenadeBolton()
{
	// End:0x1E
	if(__NFUN_119__(GrenadeBolton, none))
	{
		GrenadeBolton.__NFUN_279__();
		GrenadeBolton = none;
	}
	return;
}

// obj decompile PLPawns.ZackWard.NotifyAttachGrenade

function NotifyAttachGrenade()
{
	// End:0x1A
	if(__NFUN_119__(ZackWardController, none))
	{
		ZackWardController.NotifyAttachGrenade();
	}
	return;
}

// obj decompile PLPawns.ZackWard.NotifyAttachLeftWeapon

function NotifyAttachLeftWeapon()
{
	// End:0x1B
	if(__NFUN_119__(LeftWeapon, none))
	{
		LeftWeapon.AttachToPawn(self);
	}
	return;
}

// obj decompile PLPawns.ZackWard.NotifyDetachLeftWeapon

function NotifyDetachLeftWeapon()
{
	// End:0x1B
	if(__NFUN_119__(LeftWeapon, none))
	{
		LeftWeapon.DetachFromPawn(self);
	}
	return;
}

// obj decompile PLPawns.ZackWard.NotifyQuickThrowGrenade

function NotifyQuickThrowGrenade()
{
	// End:0x27
	if(__NFUN_130__(__NFUN_119__(ZackWardController, none), __NFUN_119__(GrenadeBolton, none)))
	{
		ZackWardController.NotifyQuickThrowGrenade();
	}
	DetachGrenadeBolton();
	return;
}

// obj decompile PLPawns.ZackWard.PlayGrenadePinPullSound

function PlayGrenadePinPullSound()
{
	// End:0x20
	if(__NFUN_119__(GrenadePinPullSound, none))
	{
		__NFUN_264__(GrenadePinPullSound, 1, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.ZackWard.PlayGrenadeThrowSound

function PlayGrenadeThrowSound()
{
	// End:0x20
	if(__NFUN_119__(GrenadeThrowSound, none))
	{
		__NFUN_264__(GrenadeThrowSound, 1, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.ZackWard.PlayMolotovLightSound

function PlayMolotovLightSound()
{
	// End:0x20
	if(__NFUN_119__(MolotovLightSound, none))
	{
		__NFUN_264__(MolotovLightSound, 1, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.ZackWard.PlayMolotovThrowSound

function PlayMolotovThrowSound()
{
	// End:0x20
	if(__NFUN_119__(MolotovThrowSound, none))
	{
		__NFUN_264__(MolotovThrowSound, 1, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.ZackWard.SetAnimRunning

simulated function SetAnimRunning()
{
	super(P2MoCapPawn).SetAnimRunning();
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	return;
}

// obj decompile PLPawns.ZackWard.SetAnimWalking

simulated function SetAnimWalking()
{
	super(P2MoCapPawn).SetAnimWalking();
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	return;
}

// obj decompile PLPawns.ZackWard.SetOnFire

function SetOnFire()
{
	local @NULL Doer;

	return;
}

// obj decompile PLPawns.ZackWard.TakeDamage

function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0xFA
	if(__NFUN_130__(__NFUN_152__(Health, 0), __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.DetachFromPawn(self);
		// End:0x77
		if(__NFUN_119__(BaseEquipment[0].WeaponClass, none))
		{
			LeftWeaponPickup = __NFUN_278__(BaseEquipment[0].WeaponClass.default.PickupClass);
		}
		// End:0xFA
		if(__NFUN_119__(LeftWeaponPickup, none))
		{
			LeftWeaponPickup.__NFUN_3970__(2);
			LeftWeaponPickup.Velocity = __NFUN_212__(__NFUN_252__(), float(512));
			LeftWeaponPickup.Velocity.Z = __NFUN_186__(LeftWeaponPickup.Velocity.Z);
			LeftWeaponRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), 65535.0000000));
			LeftWeaponPickup.__NFUN_299__(LeftWeaponRotation);
		}
	}
	return;
}
