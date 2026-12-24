// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PLHandsWeaponLeft.GiveTo

function GiveTo()
{
	local @NULL Other;

	Instigator = Other;
	__NFUN_113__('None');
	bTossedOut = false;
	ClientWeaponSet(true);
	bHidden = true;
	SetDrawScale3D(default.DrawScale3D);
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.NormalFire.BeginState

function BeginState()
{
	super.BeginState();
	PlayFiring();
	bDraw = true;
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.NormalFire.EndState

function EndState()
{
	super.EndState();
	bDraw = false;
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.NormalFire.ServerAltFire

function ServerAltFire()
{
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.NormalFire.ServerFire

function ServerFire()
{
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.PlayAltFiring

simulated function PlayAltFiring()
{
	__NFUN_259__('pl_fuckyou', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.PlayFiring

simulated function PlayFiring()
{
	__NFUN_259__('pl_fuckyou', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.RateSelf

function RateSelf()
{
	local float ReturnValue;

	return -2.0000000;
	return;
}

// obj decompile PLInventory.PLHandsWeaponLeft.RenderOverlays

simulated event RenderOverlays()
{
	local @NULL Canvas;

	ControllerFOV = 0.0000000;
	// End:0x18
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	// End:0x68
	if(__NFUN_119__(PlayerOwner, none))
	{
		bPlayerOwner = true;
		hand = int(PlayerOwner.Handedness);
		// End:0x68
		if(__NFUN_154__(hand, 2))
		{
			return;
		}
	}
	// End:0xB9
	if(__NFUN_129__(bOverrideAutoFOV))
	{
		// End:0xB9
		if(__NFUN_181__(ControllerFOV, PlayerOwner.DefaultFOV))
		{
			DisplayFOV = __NFUN_175__(PlayerOwner.DefaultFOV, float(20));
			ControllerFOV = PlayerOwner.DefaultFOV;
		}
	}
	__NFUN_267__(__NFUN_215__(Instigator.Location, Instigator.CalcDrawOffset(self)));
	newRot = Instigator.GetViewRotation();
	// End:0x118
	if(__NFUN_154__(hand, 0))
	{
		newRot.Roll = __NFUN_144__(2, default.Rotation.Roll);		
	}
	else
	{
		newRot.Roll = __NFUN_144__(default.Rotation.Roll, hand);
	}
	__NFUN_299__(newRot);
	Canvas.__NFUN_467__(self, false, true, DisplayFOV);
	return;
}
