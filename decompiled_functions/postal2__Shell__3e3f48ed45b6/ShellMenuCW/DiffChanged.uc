Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.DiffChanged'
function DiffChanged()
{
	local bool bUpdate;

	// End:0x274
	if(bUpdate)
	{
		PSG = P2GameInfoSingle(GetPlayerOwner().Level.Game);
		diffname = DifficultyCombo.GetValue();
		// End:0x6F
		if(__NFUN_122__(diffname, PSG.DifficultyNames[12]))
		{
			diffnum = 12;
			bTheyHateMeWarning = true;			
		}
		else
		{
			// End:0x9D
			if(__NFUN_122__(diffname, PSG.DifficultyNames[13]))
			{
				diffnum = 13;
				bPOSTALWarning = true;				
			}
			else
			{
				// End:0xCB
				if(__NFUN_122__(diffname, PSG.DifficultyNames[14]))
				{
					diffnum = 14;
					bImpossibleWarning = true;					
				}
				else
				{
					// End:0xF9
					if(__NFUN_122__(diffname, PSG.DifficultyNames[15]))
					{
						diffnum = 15;
						bLudicrousWarning = true;						
					}
					else
					{
						i = 0;
						J0x100:

						// End:0x13F [Loop If]
						if(__NFUN_150__(i, 16))
						{
							// End:0x135
							if(__NFUN_122__(diffname, PSG.DifficultyNames[i]))
							{
								diffnum = i;
							}
							__NFUN_165__(i);
							// [Loop Continue]
							goto J0x100;
						}
					}
				}
			}
		}
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(diffnum)));
		// End:0x1CA
		if(PSG.InCustomMode())
		{
			PSG.TheGameState.bCustomMode = false;
			PSG.bCustomMode = false;
		}
		// End:0x274
		if(__NFUN_129__(bSkipExplanation))
		{
			// End:0x1EF
			if(bTheyHateMeWarning)
			{
				WarningMenu = GoToMenu(Class'Shell.MenuTheyHateMe');
			}
			// End:0x209
			if(bPOSTALWarning)
			{
				WarningMenu = GoToMenu(Class'Shell.MenuNightmare');
			}
			// End:0x223
			if(bImpossibleWarning)
			{
				WarningMenu = GoToMenu(Class'Shell.MenuImpossible');
			}
			// End:0x23D
			if(bLudicrousWarning)
			{
				WarningMenu = GoToMenu(Class'Shell.MenuLudicrous');
			}
			// End:0x274
			if(__NFUN_130__(__NFUN_119__(WarningMenu, none), __NFUN_119__(MenuTheyHateMe(WarningMenu), none)))
			{
				MenuTheyHateMe(WarningMenu).MyMenuStart = MenuStart(self);
			}
		}
	}
	return;
}
