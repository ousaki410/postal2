// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLMountedWeaponPawn.AddDefaultInventory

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

// obj decompile PLPawns.PLMountedWeaponPawn.PlayFalling

simulated event PlayFalling()
{
	// End:0x0E
	if(bUsingMountedWeapon)
	{
		return;		
	}
	else
	{
		super(AWPerson).PlayFalling();
	}
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.PressingAltFire

simulated function PressingAltFire()
{
	local bool ReturnValue;

	return bPressingAltFire;
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.PressingFire

simulated function PressingFire()
{
	local bool ReturnValue;

	return bPressingFire;
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetAnimRunning

simulated function SetAnimRunning()
{
	// End:0x22
	if(bUsingMountedWeapon)
	{
		TurnLeftAnim = 'None';
		TurnRightAnim = 'None';		
	}
	else
	{
		super(P2MoCapPawn).SetAnimRunning();
	}
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetAnimStanding

simulated function SetAnimStanding()
{
	// End:0x22
	if(bUsingMountedWeapon)
	{
		TurnLeftAnim = 'None';
		TurnRightAnim = 'None';		
	}
	else
	{
		super(AWPerson).SetAnimStanding();
	}
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetAnimWalking

simulated function SetAnimWalking()
{
	// End:0x22
	if(bUsingMountedWeapon)
	{
		TurnLeftAnim = 'None';
		TurnRightAnim = 'None';		
	}
	else
	{
		super(P2MoCapPawn).SetAnimWalking();
	}
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetPressingAltFire

function SetPressingAltFire()
{
	local bool bNewPressingAltFire;

	bPressingAltFire = bNewPressingAltFire;
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetPressingFire

function SetPressingFire()
{
	local bool bNewPressingFire;

	bPressingFire = bNewPressingFire;
	return;
}

// obj decompile PLPawns.PLMountedWeaponPawn.SetupAnims

simulated function SetupAnims()
{
	LinkAnims();
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	MovementAnims[0] = 's_walk1';
	MovementAnims[1] = 's_walk1';
	MovementAnims[2] = 's_strafel';
	MovementAnims[3] = 's_strafer';
	return;
}
