// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SurvivalistHead.DisgustedSpitting

function DisgustedSpitting()
{
	local float fDuration;

	return;
}

// obj decompile PLPawns.SurvivalistHead.PlayAnimDead

function PlayAnimDead()
{
	return;
}

// obj decompile PLPawns.SurvivalistHead.PlayLookDown

simulated function PlayLookDown()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.SurvivalistHead.PlayLookLeft

simulated function PlayLookLeft()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.SurvivalistHead.PlayLookRight

simulated function PlayLookRight()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.SurvivalistHead.PlayLookUp

simulated function PlayLookUp()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.SurvivalistHead.SetChant

function SetChant()
{
	local bool bNewChant;

	return;
}

// obj decompile PLPawns.SurvivalistHead.SetMood

function SetMood()
{
	local byte moodNew;

	return;
}

// obj decompile PLPawns.SurvivalistHead.SetupAnims

function SetupAnims()
{
	return;
}

// obj decompile PLPawns.SurvivalistHead.SwapToBurnVictim

simulated function SwapToBurnVictim()
{
	// End:0x2C
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Skins[0] = BurnVictimHeadSkin;
		Skins[1] = BurnVictimHeadSkin;
	}
	return;
}

// obj decompile PLPawns.SurvivalistHead.Talk

function Talk()
{
	local float fDuration;

	return;
}

// obj decompile PLPawns.SurvivalistHead.yell

function yell()
{
	local float fDuration;

	return;
}
