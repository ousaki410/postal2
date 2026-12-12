Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.LoadValues'
function LoadValues()
{
	local float val;

	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice MusicVolume";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice SoundVolume";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice CompatibilityMode";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice UseEAX";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice Use3DSound";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2Dialog MemUsage";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.AudioDevice ReverseStereo";
	// End:0x22E
	if(ShowSubMenu)
	{
		aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2Player bEnableSubtitles";
		aDefaultPaths[__NFUN_165__(iDef)] = "Engine.PlayerController SubtitleLangIndex";
		aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2Player SubtitlesSize";
	}
	StoreDefaultValues();
	bUpdate = false;
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice MusicVolume")));
	MusicSlider.SetValue(__NFUN_171__(val, 10.0000000));
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice SoundVolume")));
	EffectsSlider.SetValue(__NFUN_171__(val, 10.0000000));
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Dialog MemUsage")));
	AudioMemSlider.SetValue(__NFUN_175__(val, float(1)));
	AudioModeCombo.Clear();
	iVal = 0;
	J0x373:

	// End:0x3A3 [Loop If]
	if(__NFUN_150__(iVal, 4))
	{
		AudioModeCombo.AddItem(AudioModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x373;
	}
	// End:0x40A
	if(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice CompatibilityMode"))))
	{
		AudioModeCombo.SetValue(AudioModes[3]);		
	}
	else
	{
		// End:0x466
		if(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice UseEAX"))))
		{
			AudioModeCombo.SetValue(AudioModes[2]);			
		}
		else
		{
			// End:0x4C5
			if(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice Use3DSound"))))
			{
				AudioModeCombo.SetValue(AudioModes[1]);				
			}
			else
			{
				AudioModeCombo.SetValue(AudioModes[0]);
			}
		}
	}
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.AudioDevice ReverseStereo")));
	ReverseStereoCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "FPSGame.FPSHUD bMessageBeep")));
	MessageBeepCheckbox.SetValue(flag);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "MultiBase.MpPlayer AnnouncerLevel")));
	AnnouncerSlider.SetValue(val);
	CurrentAnnouncer = Class'MultiBase.MpPlayer'.default.CustomizedAnnouncerPack;
	// End:0x618
	if(__NFUN_122__(CurrentAnnouncer, ""))
	{
		CurrentAnnouncer = "MpAnnouncer";
	}
	iVal = 0;
	J0x61F:

	// End:0x708 [Loop If]
	if(__NFUN_150__(iVal, 10))
	{
		PackageName = "MpAnnouncer";
		// End:0x65D
		if(__NFUN_151__(iVal, 0))
		{
			PackageName = __NFUN_112__(PackageName, string(iVal));
		}
		Description = Localize("AnnouncerVoiceDescriptions", PackageName, "MultiAnnouncerInfo");
		// End:0x6FE
		if(__NFUN_130__(__NFUN_123__(Description, ""), __NFUN_154__(__NFUN_126__(Description, PackageName), -1)))
		{
			AnnouncerVoiceCombo.AddItem(Description, PackageName);
			// End:0x6FE
			if(__NFUN_124__(PackageName, CurrentAnnouncer))
			{
				AnnouncerVoiceCombo.SetValue(Description);
			}
		}
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x61F;
	}
	// End:0xC1E
	if(ShowSubMenu)
	{
		flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bEnableSubtitles")));
		EnableSubtitlesCheckbox.SetValue(flag);
		SubtitlesLanguageCombo.Clear();
		// End:0x7B5
		if(bPolishHack)
		{
			SubtitlesLanguageCombo.AddItem(SubtitlesLanguages[0]);
			SubtitlesLanguageCombo.AddItem(SubtitlesLanguages[2]);			
		}
		else
		{
			iVal = 0;
			J0x7BC:

			// End:0x7EC [Loop If]
			if(__NFUN_150__(iVal, 8))
			{
				SubtitlesLanguageCombo.AddItem(SubtitlesLanguages[iVal]);
				__NFUN_165__(iVal);
				// [Loop Continue]
				goto J0x7BC;
			}
		}
		// End:0x851
		if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(0)))
		{
			SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[0]);			
		}
		else
		{
			// End:0x8B6
			if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(1)))
			{
				SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[1]);				
			}
			else
			{
				// End:0x91D
				if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(2)))
				{
					SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[2]);					
				}
				else
				{
					// End:0x984
					if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(3)))
					{
						SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[3]);						
					}
					else
					{
						// End:0x9EB
						if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(4)))
						{
							SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[4]);							
						}
						else
						{
							// End:0xA52
							if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(5)))
							{
								SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[5]);								
							}
							else
							{
								// End:0xAB9
								if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(6)))
								{
									SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[6]);									
								}
								else
								{
									// End:0xB1D
									if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(7)))
									{
										SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[7]);
									}
								}
							}
						}
					}
				}
			}
		}
		SubtitlesSizeCombo.Clear();
		iVal = 0;
		J0xB33:

		// End:0xB63 [Loop If]
		if(__NFUN_150__(iVal, 2))
		{
			SubtitlesSizeCombo.AddItem(SubtitlesSizes[iVal]);
			__NFUN_165__(iVal);
			// [Loop Continue]
			goto J0xB33;
		}
		// End:0xBC1
		if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player SubtitlesSize"))), float(1)))
		{
			SubtitlesSizeCombo.SetValue(SubtitlesSizes[0]);			
		}
		else
		{
			// End:0xC1E
			if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player SubtitlesSize"))), 1.3000000))
			{
				SubtitlesSizeCombo.SetValue(SubtitlesSizes[1]);
			}
		}
	}
	DialogCombo.Clear();
	iVal = 0;
	J0xC34:

	// End:0xC64 [Loop If]
	if(__NFUN_150__(iVal, 2))
	{
		DialogCombo.AddItem(DialogModes[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0xC34;
	}
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bLocalizedDialog")));
	// End:0xCC3
	if(__NFUN_242__(flag, true))
	{
		iVal = 1;		
	}
	else
	{
		iVal = 0;
	}
	DialogCombo.SetValue(DialogModes[iVal]);
	bUpdate = true;
	return;
}
