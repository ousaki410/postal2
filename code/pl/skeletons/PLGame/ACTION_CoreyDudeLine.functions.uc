// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.ACTION_CoreyDudeLine.InitActionFor

function InitActionFor()
	{
		local @NULL C;

		dp = PLDudePlayer(GetPlayer(C));
		// End:0x35
		if(__NFUN_119__(dp, none))
		{
			dp.SaidCoreyLine(Duration);
		}
		dp2 = TWPDudePlayer(GetPlayer(C));
		// End:0x6A
		if(__NFUN_119__(dp2, none))
		{
			dp2.SaidCoreyLine(Duration);
		}
		return false;
		return;
	}
