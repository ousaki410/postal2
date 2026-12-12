Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.RebuildMenu'
function RebuildMenu()
{
	local int i;

	MenuItems.Length = 0;
	P = GetPlayerOwner();
	AM = P2AchievementManager(P.GetEntryLevel().GetAchievementManager());
	AchIndexMax = AM.NumAchievements();
	ItemFont = 5;
	ItemAlign = 2;
	AchNum = AchIndex;
	PageMax = __NFUN_145__(AchIndexMax, ACH_MAX);
	// End:0x97
	if(__NFUN_150__(__NFUN_144__(ACH_MAX, PageMax), AchIndexMax))
	{
		__NFUN_165__(PageMax);
	}
	PageNo = __NFUN_146__(__NFUN_145__(AchNum, ACH_MAX), 1);
	AddTitle(AchTitleText, TitleFont, TitleAlign);
	AddTextItem(AchScrollHelp, "", 0);
	i = 0;
	J0xD6:

	// End:0x262 [Loop If]
	if(__NFUN_150__(i, ACH_MAX))
	{
		AchName = "";
		J0xED:

		// End:0x21C [Loop If]
		if(__NFUN_130__(__NFUN_122__(AchName, ""), __NFUN_152__(AchNum, AchIndexMax)))
		{
			AchName = AM.GetAchievementName(AchNum);
			// End:0x212
			if(__NFUN_123__(AchName, ""))
			{
				Description = AM.GetAchievementDescription(AchNum);
				UnlockProgress = AM.GetAchievementProgress(AchNum);
				AchIcon[i].HelpText = __NFUN_112__(__NFUN_112__(AchName, "\\n"), Description);
				// End:0x1E9
				if(__NFUN_123__(UnlockProgress, ""))
				{
					// End:0x1BD
					if(bUseGenericLockedTex)
					{
						AchIcon[i].t = GenericLockedTex;						
					}
					else
					{
						AchIcon[i].t = AM.GetAchievementIcon(AchNum);
					}
					// [Explicit Continue]
					goto J0x212;
				}
				AchIcon[i].t = AM.GetAchievementIcon(AchNum);
			}
			J0x212:

			__NFUN_165__(AchNum);
			// [Loop Continue]
			goto J0xED;
		}
		// End:0x258
		if(__NFUN_151__(AchNum, AchIndexMax))
		{
			AchIcon[i].t = none;
			AchIcon[i].HelpText = "";
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xD6;
	}
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	return;
}
