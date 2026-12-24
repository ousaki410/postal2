// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PLDualWieldWeapon.Destroyed

event Destroyed()
{
	super.Destroyed();
	// End:0x1D
	if(__NFUN_119__(MuzzleFlashEmitter, none))
	{
		MuzzleFlashEmitter.__NFUN_279__();
	}
	return;
}

// obj decompile PLInventory.PLDualWieldWeapon.LocalAltFire

simulated function LocalAltFire()
{
	super(P2Weapon).LocalAltFire();
	PLPlayAltFireEffects();
	return;
}

// obj decompile PLInventory.PLDualWieldWeapon.LocalFire

simulated function LocalFire()
{
	super(P2Weapon).LocalFire();
	PLPlayFireEffects();
	return;
}

// obj decompile PLInventory.PLDualWieldWeapon.PLPlayAltFireEffects

function PLPlayAltFireEffects()
{
	PLPlayFireEffects();
	return;
}

// obj decompile PLInventory.PLDualWieldWeapon.PLPlayFireEffects

function PLPlayFireEffects()
{
	// End:0x37
	if(__NFUN_119__(MuzzleFlashEmitter, none))
	{
		MuzzleFlashEmitter.SetDirection(Vector(Rotation), 0.0000000);
		MuzzleFlashEmitter.SpawnParticle(0, 1);
	}
	return;
}

// obj decompile PLInventory.PLDualWieldWeapon.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x69
	if(__NFUN_130__(__NFUN_114__(MuzzleFlashEmitter, none), __NFUN_119__(MuzzleFlashEmitterClass, none)))
	{
		MuzzleFlashEmitter = __NFUN_278__(MuzzleFlashEmitterClass);
		// End:0x69
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MuzzleFlashEmitter, none), __NFUN_255__(MuzzleFlashBone, 'None')), __NFUN_255__(MuzzleFlashBone, 'None')))
		{
			AttachToBone(MuzzleFlashEmitter, MuzzleFlashBone);
		}
	}
	return;
}
