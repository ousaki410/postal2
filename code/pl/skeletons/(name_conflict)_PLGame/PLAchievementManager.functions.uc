// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLAchievementManager.EvaluateAchievement

function EvaluateAchievement()
	{
		local @NULL Achiever;

		// End:0x11
		if(__NFUN_254__(AchievementName, 'PetitionKill'))
		{
			return false;
		}
		return super.EvaluateAchievement(Achiever, AchievementName, bDisplayInConsole);
		return;
	}
