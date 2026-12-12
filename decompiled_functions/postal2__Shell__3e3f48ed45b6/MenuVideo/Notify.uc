Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xFA
		case 1:
			switch(C)
			{
				// End:0x3B
				case ResCombo:
					bResComboChanged = bUpdate;
					// End:0xF7
					break;
				// End:0x53
				case BrightnessSlider:
					bBrightnessSliderChanged = bUpdate;
					// End:0xF7
					break;
				// End:0x6B
				case ContrastSlider:
					bContrastSliderChanged = bUpdate;
					// End:0xF7
					break;
				// End:0x83
				case GammaSlider:
					bGammaSliderChanged = bUpdate;
					// End:0xF7
					break;
				// End:0x9B
				case TripleBufferCheckbox:
					bTripleBufferCheckboxChanged = bUpdate;
					// End:0xF7
					break;
				// End:0xAC
				case OpenGLCheckbox:
					OpenGLCheckboxChanged();
					// End:0xF7
					break;
				// End:0xC4
				case WidescreenStretchCheckbox:
					bWidescreenStretchCheckboxChanged = bUpdate;
					// End:0xF7
					break;
				// End:0xDC
				case WindowModeCombo:
					bWindowModeComboChanged = bUpdate;
					// End:0xF7
					break;
				// End:0xF4
				case DisplayNumberSlider:
					bDisplayNumberSliderChanged = bUpdate;
					// End:0xF7
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x142
			break;
		// End:0x13F
		case 2:
			switch(C)
			{
				// End:0x117
				case BackChoice:
					MaybeGoBack();
					// End:0x13C
					break;
				// End:0x128
				case RestoreChoice:
					SetDefaultValues();
					// End:0x13C
					break;
				// End:0x139
				case ApplyChoice:
					ApplyChoiceSelected();
					// End:0x13C
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x142
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
