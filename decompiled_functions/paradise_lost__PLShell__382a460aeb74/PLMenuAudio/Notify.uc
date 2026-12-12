Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.Notify'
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
