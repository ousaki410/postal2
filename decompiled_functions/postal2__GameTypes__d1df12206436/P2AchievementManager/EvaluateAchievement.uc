Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.EvaluateAchievement'
function EvaluateAchievement()
{
	local @NULL Achiever;

	// End:0x11
	if(__NFUN_254__(AchievementName, 'TEST_ACHIEVEMENT'))
	{
		return true;
	}
	// End:0x68
	if(__NFUN_132__(__NFUN_132__(__NFUN_254__(AchievementName, 'None'), __NFUN_114__(P2Player(Achiever), none)), P2GameInfoSingle(Achiever.Level.Game).TheGameState.DidPlayerCheat()))
	{
		return false;
	}
	AchNum = -1;
	i = 0;
	J0x7A:

	// End:0xBC [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0xB2
		if(__NFUN_254__(AchievementName, Achievements[i].APIName))
		{
			AchNum = i;
			// [Explicit Break]
			goto J0xBC;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x7A;
	}
	J0xBC:

	// End:0xCD
	if(__NFUN_154__(AchNum, -1))
	{
		return false;
	}
	// End:0xE3
	if(Achievements[AchNum].bUnlocked)
	{
		return false;
	}
	// End:0xF9
	if(Achievements[AchNum].bIgnore)
	{
		return false;
	}
	// End:0x1CB
	if(__NFUN_254__(AchievementName, 'CatHoarder'))
	{
		// End:0x194
		if(__NFUN_119__(Achiever.Pawn, none))
		{
			Inv = Achiever.Pawn.Inventory;
			J0x139:

			// End:0x194 [Loop If]
			if(__NFUN_119__(Inv, none))
			{
				// End:0x17D
				if(__NFUN_130__(__NFUN_119__(P2PowerupInv(Inv), none), Inv.__NFUN_303__('catinv')))
				{
					Cats = P2PowerupInv(Inv);
					// [Explicit Break]
					goto J0x194;
				}
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0x139;
			}
		}
		J0x194:

		// End:0x1C8
		if(__NFUN_132__(__NFUN_114__(Cats, none), __NFUN_176__(Cats.Amount, float(Achievements[AchNum].UnlockValue_int))))
		{
			return false;
		}		
	}
	else
	{
		// End:0x249
		if(__NFUN_254__(AchievementName, 'EqualOpportunityKiller'))
		{
			// End:0x246
			if(__NFUN_132__(__NFUN_132__(__NFUN_150__(Stats[11].StatValue_int, Achievements[AchNum].UnlockValue_int), __NFUN_150__(Stats[12].StatValue_int, Achievements[AchNum].UnlockValue_int)), __NFUN_150__(Stats[13].StatValue_int, Achievements[AchNum].UnlockValue_int)))
			{
				return false;
			}			
		}
		else
		{
			// End:0x2B5
			if(__NFUN_254__(AchievementName, 'GameComplete'))
			{
				// End:0x2B2
				if(__NFUN_132__(__NFUN_129__(P2GameInfoSingle(Achiever.Level.Game).FinallyOver()), __NFUN_129__(P2GameInfoSingle(Achiever.Level.Game).GinallyOver())))
				{
					return false;
				}				
			}
			else
			{
				// End:0x38F
				if(__NFUN_155__(int(Stats[Achievements[AchNum].ProgressStat].StatType), int(0)))
				{
					// End:0x335
					if(__NFUN_130__(__NFUN_154__(int(Stats[Achievements[AchNum].ProgressStat].StatType), int(1)), __NFUN_150__(Stats[Achievements[AchNum].ProgressStat].StatValue_int, Achievements[AchNum].UnlockValue_int)))
					{
						return false;
					}
					// End:0x38F
					if(__NFUN_130__(__NFUN_154__(int(Stats[Achievements[AchNum].ProgressStat].StatType), int(2)), __NFUN_176__(Stats[Achievements[AchNum].ProgressStat].StatValue_float, Achievements[AchNum].UnlockValue_float)))
					{
						return false;
					}
				}
			}
		}
	}
	// End:0x449
	if(bDisplayAchievements)
	{
		// End:0x3D7
		if(bDisplayInConsole)
		{
			Achiever.ClientMessage(__NFUN_168__("Achievement Unlocked!", AchievementsDisplayName[AchNum]));			
		}
		else
		{
			AchievementHUD(Achiever.myHUD).AchievementUnlocked(AchievementsDisplayName[AchNum], AchievementsDescription[AchNum], Achievements[AchNum].UnlockedTex);
		}
		// End:0x449
		if(__NFUN_129__(Achievements[AchNum].bNoComment))
		{
			P2Player(Achiever).CommentOnAchievement(AchNum);
		}
	}
	Achievements[AchNum].bUnlocked = true;
	AchievementValues[AchNum].bUnlocked = Achievements[AchNum].bUnlocked;
	__NFUN_536__();
	return true;
	return;
}
