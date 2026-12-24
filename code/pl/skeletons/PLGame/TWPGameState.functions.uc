// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.TWPGameState.GetPlayerRankingSpeedRun

function GetPlayerRankingSpeedRun()
	{
		local string ReturnValue;

		// End:0x7B
		if(__NFUN_129__(DidPlayerCheat()))
		{
			// End:0x27
			if(__NFUN_178__(TimeElapsed, __NFUN_174__(3600.0000000, 1800.0000000)))
			{
				return MegaSpeedRanking;
			}
			// End:0x43
			if(__NFUN_178__(TimeElapsed, __NFUN_174__(4500.0000000, 2700.0000000)))
			{
				return UltraSpeedRanking;
			}
			// End:0x5F
			if(__NFUN_178__(TimeElapsed, __NFUN_174__(5400.0000000, 3600.0000000)))
			{
				return SuperSpeedRanking;
			}
			// End:0x7B
			if(__NFUN_178__(TimeElapsed, __NFUN_174__(6300.0000000, 5400.0000000)))
			{
				return SpeedRanking;
			}
		}
		return;
	}

// obj decompile PLGame.TWPGameState.RemovePersistanceForNewDay

function RemovePersistanceForNewDay()
	{
		local @NULL PlayerPawn;

		super.RemovePersistanceForNewDay(PlayerPawn);
		// End:0x2D
		if(__NFUN_132__(__NFUN_154__(CurrentDay, 7), __NFUN_154__(CurrentDay, 13)))
		{
			CurrentHaters.Length = 0;
		}
		return;
	}
