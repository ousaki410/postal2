// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.PLPostalDude.DudeCheckHeadSkin

function DudeCheckHeadSkin()
	{
		DudeCheckHeadOffset();
		// End:0x5B
		if(__NFUN_129__(PLGameInfo(Level.Game).DudeShouldBeBandaged()))
		{
			// End:0x58
			if(__NFUN_114__(myHead.Skins[1], PostInjuryHeadSkin))
			{
				myHead.Skins[1] = PreInjuryHeadSkin;
			}			
		}
		else
		{
			// End:0x8B
			if(__NFUN_114__(myHead.Skins[1], PreInjuryHeadSkin))
			{
				myHead.Skins[1] = PostInjuryHeadSkin;
			}
		}
		return;
	}
