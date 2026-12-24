// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLCowPawn.BeingMilkedBy

function BeingMilkedBy()
{
	local @NULL Milker;

	// End:0x29
	if(__NFUN_119__(PLCowController(Controller), none))
	{
		PLCowController(Controller).BeingMilkedBy(Milker);
	}
	// End:0x66
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Milker, none), __NFUN_178__(CowMilk, float(0))), bDiesAfterMilked))
	{
		Health = 0;
		Died(none, Class'Engine.Suicided', Location);
	}
	return;
}

// obj decompile PLPawns.PLCowPawn.GetAnimStunIn

function GetAnimStunIn()
{
	local name ReturnValue;

	return 'stun_in';
	return;
}

// obj decompile PLPawns.PLCowPawn.GetAnimStunLoop

function GetAnimStunLoop()
{
	local name ReturnValue;

	return 'stun_loop';
	return;
}

// obj decompile PLPawns.PLCowPawn.GetAnimStunOut

function GetAnimStunOut()
{
	local name ReturnValue;

	return 'stun_out';
	return;
}

// obj decompile PLPawns.PLCowPawn.PlayAnimStunIn

function PlayAnimStunIn()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimStunIn(), 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.PLCowPawn.PlayAnimStunLoop

function PlayAnimStunLoop()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimStunLoop(), 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.PLCowPawn.PlayAnimStunOut

function PlayAnimStunOut()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimStunOut(), 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.PLCowPawn.PlayHitWallSound

function PlayHitWallSound()
{
	__NFUN_264__(HitWallSound, 3,,,, GenPitch());
	return;
}

// obj decompile PLPawns.PLCowPawn.PostBeginPlay

simulated function PostBeginPlay()
{
	CowMilk = CowMilkMax;
	super(AnimalPawn).PostBeginPlay();
	return;
}
