Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.C4ErrandFix'
function C4ErrandFix()
{
	local int i;

	plgs = PLGameState(TheGameState);
	// End:0x1D
	if(__NFUN_114__(plgs, none))
	{
		return;
	}
	i = 0;
	J0x24:

	// End:0x98 [Loop If]
	if(__NFUN_150__(i, plgs.GameStateVariables.Length))
	{
		// End:0x8E
		if(__NFUN_130__(__NFUN_254__(plgs.GameStateVariables[i].VarName, 'C4Done'), __NFUN_180__(plgs.GameStateVariables[i].Value, float(1))))
		{
			bC4Done = true;
			// [Explicit Break]
			goto J0x98;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x24;
	}
	J0x98:

	// End:0xB6
	if(bC4Done)
	{
		// End:0xB5
		foreach __NFUN_313__(Class'PLInventory.C4Pickup', pick)
		{
			// End:0xB5
			break;			
		}		
	}
	// End:0xC9
	if(__NFUN_119__(pick, none))
	{
		bC4Done = false;
	}
	// End:0x235
	if(__NFUN_130__(bC4Done, __NFUN_129__(IsErrandCompleted("GetC4"))))
	{
		i = 0;
		J0xED:

		// End:0x235 [Loop If]
		if(__NFUN_150__(i, Days[4].Errands.Length))
		{
			// End:0x22B
			if(__NFUN_122__(Days[4].Errands[i].UniqueName, "GetC4"))
			{
				Days[4].Errands[i].ForceCompletion(TheGameState, GetPlayer());
				SaveCompletedErrand(4, i);
				// End:0x193
				if(__NFUN_154__(4, TheGameState.CurrentDay))
				{
					__NFUN_165__(TheGameState.ErrandsCompletedToday);
				}
				GetPlayer().ClientMessage("Broken game save detected - 'Get C4' errand has been marked as completed for you.");
				// End:0x228
				if(__NFUN_122__(Level.Title, "Survivalist Encampment"))
				{
					__NFUN_113__('C4BrokenState');
				}
				// [Explicit Break]
				goto J0x235;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xED;
		}
	}
	J0x235:

	return;
}
