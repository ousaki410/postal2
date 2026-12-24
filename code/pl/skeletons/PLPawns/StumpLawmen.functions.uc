// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.StumpLawmen.SetupStump

simulated function SetupStump()
{
	local @NULL NewSkin;

	// End:0x45
	if(__NFUN_132__(__NFUN_114__(Owner.Skins[0], BluS1), __NFUN_114__(Owner.Skins[0], BluS2)))
	{
		ShirtColor = "BluS";		
	}
	else
	{
		// End:0x8A
		if(__NFUN_132__(__NFUN_114__(Owner.Skins[0], BrnS1), __NFUN_114__(Owner.Skins[0], BrnS2)))
		{
			ShirtColor = "BrnS";			
		}
		else
		{
			// End:0xCC
			if(__NFUN_132__(__NFUN_114__(Owner.Skins[0], WhtS1), __NFUN_114__(Owner.Skins[0], WhtS2)))
			{
				ShirtColor = "WhtS";
			}
		}
	}
	// End:0xF3
	if(__NFUN_114__(Owner.Skins[1], WC))
	{
		CoatColor = "WC";		
	}
	else
	{
		// End:0x11C
		if(__NFUN_114__(Owner.Skins[1], BlkJ))
		{
			CoatColor = "BlkJ";			
		}
		else
		{
			// End:0x142
			if(__NFUN_114__(Owner.Skins[1], BrnJ))
			{
				CoatColor = "BrnJ";
			}
		}
	}
	GibName = __NFUN_112__(__NFUN_112__(__NFUN_112__("PLCharacterSkins.Gibs.Gib_LM_", CoatColor), "_"), ShirtColor);
	GibSkin = Material(DynamicLoadObject(GibName, Class'Engine.Material'));
	super.SetupStump(GibSkin, NewAmbientGlow, bNewFat, bNewFemale, bNewPants, bNewSkirt);
	return;
}
