Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x110
		case 1:
			switch(C)
			{
				// End:0x34
				case MusicSlider:
					MusicSliderChanged();
					// End:0x10D
					break;
				// End:0x45
				case EffectsSlider:
					EffectsSliderChanged();
					// End:0x10D
					break;
				// End:0x56
				case AudioMemSlider:
					AudioMemSliderChanged();
					// End:0x10D
					break;
				// End:0x67
				case AudioModeCombo:
					AudioModeChanged();
					// End:0x10D
					break;
				// End:0x78
				case ReverseStereoCheckbox:
					ReverseStereoCheckboxChanged();
					// End:0x10D
					break;
				// End:0x89
				case MessageBeepCheckbox:
					MessageBeepCheckboxChanged();
					// End:0x10D
					break;
				// End:0x9A
				case AnnouncerSlider:
					AnnouncerSliderChanged();
					// End:0x10D
					break;
				// End:0xAB
				case AnnouncerVoiceCombo:
					AnnouncerVoiceComboChanged();
					// End:0x10D
					break;
				// End:0xC5
				case EnableSubtitlesCheckbox:
					// End:0xC2
					if(ShowSubMenu)
					{
						EnableSubtitlesCheckboxChanged();
					}
					// End:0x10D
					break;
				// End:0xDF
				case SubtitlesLanguageCombo:
					// End:0xDC
					if(ShowSubMenu)
					{
						SubtitlesLanguageChanged();
					}
					// End:0x10D
					break;
				// End:0xF9
				case SubtitlesSizeCombo:
					// End:0xF6
					if(ShowSubMenu)
					{
						SubtitlesSizeChanged();
					}
					// End:0x10D
					break;
				// End:0x10A
				case DialogCombo:
					DialogComboChanged();
					// End:0x10D
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x144
			break;
		// End:0x141
		case 2:
			switch(C)
			{
				// End:0x12D
				case RestoreChoice:
					SetDefaultValues();
					// End:0x13E
					break;
				// End:0x13B
				case BackChoice:
					GoBack();
				// End:0xFFFF
				default:
					break;
			}
			// End:0x144
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
