// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuAudio.AnnouncerSliderChanged

function AnnouncerSliderChanged()
{
	// End:0x57
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "MultiBase.MpPlayer AnnouncerLevel"), string(AnnouncerSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.AnnouncerVoiceComboChanged

function AnnouncerVoiceComboChanged()
{
	local @NULL TestSound;

	// End:0xCC
	if(bUpdate)
	{
		Class'MultiBase.MpPlayer'.default.CustomizedAnnouncerPack = AnnouncerVoiceCombo.GetValue2();
		Class'MultiBase.MpPlayer'.static.StaticSaveConfig();
		// End:0x6B
		if(__NFUN_119__(MpPlayer(GetPlayerOwner()), none))
		{
			MpPlayer(GetPlayerOwner()).CustomizedAnnouncerPack = AnnouncerVoiceCombo.GetValue2();
		}
		TestSound = Sound(DynamicLoadObject(__NFUN_112__(__NFUN_112__(AnnouncerVoiceCombo.GetValue2(), "."), "Announcer30sec"), Class'Engine.Sound'));
		// End:0xCC
		if(__NFUN_119__(TestSound, none))
		{
			LookAndFeel.PlayThisLocalSound(self, TestSound, 1.0000000);
		}
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.AudioMemSliderChanged

function AudioMemSliderChanged()
{
	// End:0xBF
	if(bUpdate)
	{
		// End:0x49
		if(GetLevel().IsDemoBuild())
		{
			MessageBox(NoMemUseageTitle, NoMemUseageText, 2, 3, 3);
			AudioMemSlider.SetValue(0.0000000);			
		}
		else
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Dialog MemUsage"), string(__NFUN_174__(AudioMemSlider.GetValue(), float(1)))));
			P2GameInfo(GetPlayerOwner().Level.Game).SetDialogMemUsage();
		}
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.AudioModeChanged

function AudioModeChanged()
{
	local string NewAudioMode;

	// End:0x40B
	if(bUpdate)
	{
		NewAudioMode = AudioModeCombo.GetValue();
		// End:0x116
		if(__NFUN_122__(NewAudioMode, AudioModes[3]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "false"));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "true"));			
		}
		else
		{
			// End:0x20E
			if(__NFUN_122__(NewAudioMode, AudioModes[0]))
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "false"));
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));				
			}
			else
			{
				// End:0x30B
				if(__NFUN_122__(NewAudioMode, AudioModes[1]))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "false"));
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "true"));
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));
					ShowPerformanceWarning();					
				}
				else
				{
					// End:0x405
					if(__NFUN_122__(NewAudioMode, AudioModes[2]))
					{
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice UseEAX"), "true"));
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice Use3DSound"), "true"));
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice CompatibilityMode"), "false"));
						ShowPerformanceWarning();
					}
				}
			}
		}
		RebootAudio();
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.CreateMenuContents

function CreateMenuContents()
{
	local string Str;

	super.CreateMenuContents();
	AddTitle(AudioTitleText, TitleFont, TitleAlign);
	MusicSlider = AddSlider(MusicText, MusicHelp, ItemFont, 0, 10);
	EffectsSlider = AddSlider(EffectsText, EffectsHelp, ItemFont, 0, 10);
	// End:0x78
	if(GetLevel().IsDemoBuild())
	{
		Str = OptionUnavailableInDemoHelpText;		
	}
	else
	{
		Str = AudioMemHelp;
	}
	AudioModeCombo = AddComboBox(AudioModeText, AudioModeHelp, ItemFont);
	ReverseStereoCheckbox = AddCheckbox(ReverseStereoText, ReverseStereoHelp, ItemFont);
	ShowSubMenu = P2Player(GetPlayerOwner()).bAllowSubs;
	// End:0x12F
	if(ShowSubMenu)
	{
		EnableSubtitlesCheckbox = AddCheckbox(EnableSubtitlesText, EnableSubtitlesHelp, ItemFont);
		SubtitlesLanguageCombo = AddComboBox(SubtitlesLanguageText, SubtitlesLanguageHelp, ItemFont);
		SubtitlesSizeCombo = AddComboBox(SubtitlesSizeText, SubtitlesSizeHelp, ItemFont);
	}
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}

// obj decompile PLShell.PLMenuAudio.EffectsSliderChanged

function EffectsSliderChanged()
{
	// End:0x6C
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice SoundVolume"), string(__NFUN_172__(EffectsSlider.GetValue(), 10.0000000))));
		RebootAudio();
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.EnableSubtitlesCheckboxChanged

function EnableSubtitlesCheckboxChanged()
{
	// End:0x5B
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player bEnableSubtitles"), string(EnableSubtitlesCheckbox.bChecked)));
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.LoadValues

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
	// End:0x9E3
	if(ShowSubMenu)
	{
		flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bEnableSubtitles")));
		EnableSubtitlesCheckbox.SetValue(flag);
		SubtitlesLanguageCombo.Clear();
		iVal = 0;
		J0x783:

		// End:0x7B3 [Loop If]
		if(__NFUN_150__(iVal, 3))
		{
			SubtitlesLanguageCombo.AddItem(SubtitlesLanguages[iVal]);
			__NFUN_165__(iVal);
			// [Loop Continue]
			goto J0x783;
		}
		// End:0x818
		if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(0)))
		{
			SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[0]);			
		}
		else
		{
			// End:0x87E
			if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(3)))
			{
				SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[1]);				
			}
			else
			{
				// End:0x8E2
				if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController SubtitleLangIndex"))), float(4)))
				{
					SubtitlesLanguageCombo.SetValue(SubtitlesLanguages[2]);
				}
			}
		}
		SubtitlesSizeCombo.Clear();
		iVal = 0;
		J0x8F8:

		// End:0x928 [Loop If]
		if(__NFUN_150__(iVal, 2))
		{
			SubtitlesSizeCombo.AddItem(SubtitlesSizes[iVal]);
			__NFUN_165__(iVal);
			// [Loop Continue]
			goto J0x8F8;
		}
		// End:0x986
		if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player SubtitlesSize"))), float(1)))
		{
			SubtitlesSizeCombo.SetValue(SubtitlesSizes[0]);			
		}
		else
		{
			// End:0x9E3
			if(__NFUN_180__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player SubtitlesSize"))), 1.3000000))
			{
				SubtitlesSizeCombo.SetValue(SubtitlesSizes[1]);
			}
		}
	}
	bUpdate = true;
	return;
}

// obj decompile PLShell.PLMenuAudio.MessageBeepCheckboxChanged

function MessageBeepCheckboxChanged()
{
	// End:0x51
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "FPSGame.FPSHUD bMessageBeep"), string(MessageBeepCheckbox.bChecked)));
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.MusicSliderChanged

function MusicSliderChanged()
{
	// End:0x6C
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice MusicVolume"), string(__NFUN_172__(MusicSlider.GetValue(), 10.0000000))));
		RebootAudio();
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.Notify

function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xFF
		case 1:
			switch(C)
			{
				// End:0x34
				case MusicSlider:
					MusicSliderChanged();
					// End:0xFC
					break;
				// End:0x45
				case EffectsSlider:
					EffectsSliderChanged();
					// End:0xFC
					break;
				// End:0x56
				case AudioMemSlider:
					AudioMemSliderChanged();
					// End:0xFC
					break;
				// End:0x67
				case AudioModeCombo:
					AudioModeChanged();
					// End:0xFC
					break;
				// End:0x78
				case ReverseStereoCheckbox:
					ReverseStereoCheckboxChanged();
					// End:0xFC
					break;
				// End:0x89
				case MessageBeepCheckbox:
					MessageBeepCheckboxChanged();
					// End:0xFC
					break;
				// End:0x9A
				case AnnouncerSlider:
					AnnouncerSliderChanged();
					// End:0xFC
					break;
				// End:0xAB
				case AnnouncerVoiceCombo:
					AnnouncerVoiceComboChanged();
					// End:0xFC
					break;
				// End:0xC5
				case EnableSubtitlesCheckbox:
					// End:0xC2
					if(ShowSubMenu)
					{
						EnableSubtitlesCheckboxChanged();
					}
					// End:0xFC
					break;
				// End:0xDF
				case SubtitlesLanguageCombo:
					// End:0xDC
					if(ShowSubMenu)
					{
						SubtitlesLanguageChanged();
					}
					// End:0xFC
					break;
				// End:0xF9
				case SubtitlesSizeCombo:
					// End:0xF6
					if(ShowSubMenu)
					{
						SubtitlesSizeChanged();
					}
					// End:0xFC
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x133
			break;
		// End:0x130
		case 2:
			switch(C)
			{
				// End:0x11C
				case RestoreChoice:
					SetDefaultValues();
					// End:0x12D
					break;
				// End:0x12A
				case BackChoice:
					GoBack();
				// End:0xFFFF
				default:
					break;
			}
			// End:0x133
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.RebootAudio

function RebootAudio()
{
	GetPlayerOwner().ConsoleCommand("SOUND_REBOOT");
	FPSGameInfo(GetPlayerOwner().Level.Game).RestoreMusicAfterAudioReboot();
	// End:0xB4
	if(__NFUN_130__(__NFUN_123__(GetPlayerOwner().Level.Song, ""), __NFUN_123__(GetPlayerOwner().Level.Song, "None")))
	{
		GetPlayerOwner().ClientSetMusic(GetPlayerOwner().Level.Song, 1);
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.ReverseStereoCheckboxChanged

function ReverseStereoCheckboxChanged()
{
	// End:0x67
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice ReverseStereo"), string(ReverseStereoCheckbox.bChecked)));
		RebootAudio();
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.SetDefaultValues

function SetDefaultValues()
{
	local float val;

	bAsk = false;
	RestoreDefaultValues();
	bAsk = true;
	LoadValues();
	return;
}

// obj decompile PLShell.PLMenuAudio.SubtitlesLanguageChanged

function SubtitlesLanguageChanged()
{
	local string NewSubtitlesLanguage;

	// End:0x130
	if(bUpdate)
	{
		NewSubtitlesLanguage = SubtitlesLanguageCombo.GetValue();
		// End:0x7A
		if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "0"));			
		}
		else
		{
			// End:0xD6
			if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[1]))
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "3"));				
			}
			else
			{
				// End:0x130
				if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[2]))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "4"));
				}
			}
		}
	}
	return;
}

// obj decompile PLShell.PLMenuAudio.SubtitlesSizeChanged

function SubtitlesSizeChanged()
{
	local string NewSubtitlesSize;

	// End:0xC7
	if(bUpdate)
	{
		NewSubtitlesSize = SubtitlesSizeCombo.GetValue();
		// End:0x73
		if(__NFUN_122__(NewSubtitlesSize, SubtitlesSizes[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player SubtitlesSize"), "1"));			
		}
		else
		{
			// End:0xC7
			if(__NFUN_122__(NewSubtitlesSize, SubtitlesSizes[1]))
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player SubtitlesSize"), "1.3"));
			}
		}
	}
	return;
}
