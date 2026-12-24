// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.PLAchievementManager.EvaluateAchievement

function EvaluateAchievement()
	{
		local @NULL Achiever;

		// End:0x82
		if(__NFUN_254__(AchievementName, 'PetitionKill'))
		{
			// End:0x82
			if(__NFUN_132__(__NFUN_130__(__NFUN_119__(TWPGameInfo(Achiever.Level.Game), none), TWPGameInfo(Achiever.Level.Game).IsSecondWeek()), __NFUN_119__(PLGameInfo(Achiever.Level.Game), none)))
			{
				return false;
			}
		}
		return super.EvaluateAchievement(Achiever, AchievementName, bDisplayInConsole);
		return;
	}
