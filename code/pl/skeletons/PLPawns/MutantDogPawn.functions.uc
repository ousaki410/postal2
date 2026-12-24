// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MutantDogPawn.PlayAttack2

function PlayAttack2()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimPounce(), 1.5000000, 0.2000000);
	__NFUN_264__(BitingSounds[__NFUN_167__(2)], 5,,,, GenPitch());
	GroundSpeed = PounceSpeed;
	return;
}

// obj decompile PLPawns.MutantDogPawn.SetAnimRunning

simulated function SetAnimRunning()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('Run', 1.5000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.MutantDogPawn.SetAnimRunningScared

simulated function SetAnimRunningScared()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('run_scared', 1.7500000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.MutantDogPawn.SetAnimTrotting

simulated function SetAnimTrotting()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('Walk', 1.4000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.MutantDogPawn.SetAnimWalking

simulated function SetAnimWalking()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('Walk', 0.7000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.MutantDogPawn.SnapStream

function SnapStream()
{
	local @NULL StartPos;

	checkcoords = GetBoneCoords('Bip01 pelvis');
	UrinePourFeeder(UrineStream).__NFUN_267__(checkcoords.Origin);
	UrinePourFeeder(UrineStream).SetDir(checkcoords.Origin, checkcoords.XAxis);
	return;
}
