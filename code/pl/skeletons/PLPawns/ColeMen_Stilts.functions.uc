// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ColeMen_Stilts.PostBeginPlay

simulated function PostBeginPlay()
{
	local @NULL Skin;

	super.PostBeginPlay();
	Skin = Skins[0];
	Skins[0] = Skins[1];
	Skins[1] = Skin;
	return;
}

// obj decompile PLPawns.ColeMen_Stilts.PreBeginPlay

simulated function PreBeginPlay()
{
	local @NULL Skin;

	Skin = Skins[0];
	Skins[0] = Skins[1];
	Skins[1] = Skin;
	super(P2MoCapPawn).PreBeginPlay();
	return;
}
