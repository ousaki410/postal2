Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.SetGammaSlidersEnabled'
function SetGammaSlidersEnabled()
{
	local bool bEnabled;

	ShellSliderControl(BrightnessSlider).bActive = bEnabled;
	ShellSliderControl(ContrastSlider).bActive = bEnabled;
	ShellSliderControl(GammaSlider).bActive = bEnabled;
	// End:0x99
	if(bEnabled)
	{
		BrightnessSlider.SetHelpText(BrightnessHelp);
		ContrastSlider.SetHelpText(ContrastHelp);
		GammaSlider.SetHelpText(GammaHelp);		
	}
	else
	{
		BrightnessSlider.SetHelpText(SliderUnavailableInWindowedMode);
		ContrastSlider.SetHelpText(SliderUnavailableInWindowedMode);
		GammaSlider.SetHelpText(SliderUnavailableInWindowedMode);
	}
	return;
}
