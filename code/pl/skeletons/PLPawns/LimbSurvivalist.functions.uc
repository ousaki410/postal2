// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.LimbSurvivalist.SetupLimb

simulated function SetupLimb()
{
	local @NULL NewSkin;

	NewSkin = OverrideSkin;
	super.SetupLimb(NewSkin, NewAmbientGlow, LimbRot, bNewFat, bNewFemale, bNewPants);
	return;
}
