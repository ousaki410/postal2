Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.ApplyChoiceSelected'
function ApplyChoiceSelected()
{
	local string ResComboText;

	// End:0x21
	if(bResComboChanged)
	{
		ResComboText = ResCombo.GetValue();		
	}
	else
	{
		ResComboText = "";
	}
	// End:0x38
	if(bBrightnessSliderChanged)
	{
		BrightnessSliderChanged();
	}
	// End:0x47
	if(bContrastSliderChanged)
	{
		ContrastSliderChanged();
	}
	// End:0x56
	if(bGammaSliderChanged)
	{
		GammaSliderChanged();
	}
	// End:0x65
	if(bVSyncCheckboxChanged)
	{
		VSyncCheckboxChanged();
	}
	// End:0x74
	if(bTripleBufferCheckboxChanged)
	{
		TripleBufferCheckboxChanged();
	}
	// End:0x83
	if(bWidescreenStretchCheckboxChanged)
	{
		WidescreenStretchCheckboxChanged();
	}
	// End:0x92
	if(bWindowModeComboChanged)
	{
		WindowModeComboChanged();
	}
	// End:0xA1
	if(bDisplayNumberSliderChanged)
	{
		DisplayNumberSliderChanged();
	}
	// End:0xD7
	if(__NFUN_123__(ResComboText, ""))
	{
		bUpdate = false;
		ResCombo.SetValue(ResComboText);
		bUpdate = true;
		ResComboChanged();
	}
	bWindowModeComboChanged = false;
	bBrightnessSliderChanged = false;
	bContrastSliderChanged = false;
	bGammaSliderChanged = false;
	bVSyncCheckboxChanged = false;
	bTripleBufferCheckboxChanged = false;
	bWidescreenStretchCheckboxChanged = false;
	bResComboChanged = false;
	UpdateResolution();
	// End:0x167
	if(__NFUN_130__(PlatformIsWindows(), __NFUN_122__(WindowModeCombo.GetValue(), WindowModeSettings[int(2)])))
	{
		ConfirmRes = MessageBox(ConfirmChangesTitle, ConfirmChangesTextFullscreenWindowed, 0, 2, 1, 10);		
	}
	else
	{
		ConfirmRes = MessageBox(ConfirmChangesTitle, ConfirmChangesText, 0, 2, 1, 10);
	}
	return;
}
