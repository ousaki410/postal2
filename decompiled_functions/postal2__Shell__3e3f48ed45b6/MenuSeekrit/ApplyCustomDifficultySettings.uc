Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSeekrit.ApplyCustomDifficultySettings'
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
		// End:0x4D
		if(__NFUN_122__(ViolenceName, ViolenceModes[1]))
		{
			bMeleeMode = true;			
		}
		else
		{
			// End:0x6A
			if(__NFUN_122__(ViolenceName, ViolenceModes[3]))
			{
				bHestonMode = true;				
			}
			else
			{
				// End:0x87
				if(__NFUN_122__(ViolenceName, ViolenceModes[4]))
				{
					bInsaneoMode = true;					
				}
				else
				{
					// End:0xA4
					if(__NFUN_122__(ViolenceName, ViolenceModes[5]))
					{
						bLudicrousMode = true;						
					}
					else
					{
						// End:0xBE
						if(__NFUN_122__(ViolenceName, ViolenceModes[6]))
						{
							bNukeMode = true;
						}
					}
				}
			}
		}
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficulty"), string(NPCDifficultySlider.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(16)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLieberMode"), string(bLieberMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHestonMode"), string(bHestonMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bInsaneoMode"), string(bInsaneoMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLudicrousMode"), string(bLudicrousMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bNukeMode"), string(bNukeMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMeeleMode"), string(bMeleeMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bCustomMode"), "true"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(TheyHateMeCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bExpertMode"), string(ExpertCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bVeteranMode"), string(VeteranCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bMasochistMode"), string(MasochistCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHardLieberMode"), string(HardLiebermodeCheckbox.GetValue())));
	// End:0x52E
	if(bStartWith30Lives)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfoSingle bContraMode"), "true"));
	}
	return;
}
