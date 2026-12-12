Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuSeekrit.ApplyCustomDifficultySettings'
function ApplyCustomDifficultySettings()
{
	local bool bLieberMode;

	ViolenceName = ViolenceModeCombo.GetValue();
	// End:0x31
	if(__NFUN_122__(ViolenceName, ViolenceModes[0]))
	{
		bLieberMode = true;		
	}
	else
	{
		// End:0x4E
		if(__NFUN_122__(ViolenceName, ViolenceModes[2]))
		{
			bHestonMode = true;			
		}
		else
		{
			// End:0x6B
			if(__NFUN_122__(ViolenceName, ViolenceModes[3]))
			{
				bInsaneoMode = true;				
			}
			else
			{
				// End:0x85
				if(__NFUN_122__(ViolenceName, ViolenceModes[4]))
				{
					bLudicrousMode = true;
				}
			}
		}
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficulty"), string(NPCDifficultySlider.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(15)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLieberMode"), string(bLieberMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHestonMode"), string(bHestonMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bInsaneoMode"), string(bInsaneoMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLudicrousMode"), string(bLudicrousMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bCustomMode"), "true"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(TheyHateMeCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bExpertMode"), string(ExpertCheckbox.GetValue())));
	// End:0x377
	if(bStartWith30Lives)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfoSingle bContraMode"), "true"));
	}
	return;
}
