Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(VideoTitleText, TitleFont, TitleAlign);
	ResCombo = AddComboBox(ResText, ResHelp, ItemFont);
	WindowModeCombo = AddComboBox(WindowModeText, WindowModeHelp, ItemFont);
	// End:0x79
	if(__NFUN_129__(PlatformIsWindows()))
	{
		DisplayNumberSlider = AddSlider(DisplayNumberSliderText, DisplayNumberSliderHelp, ItemFont, 0, 1);
	}
	WidescreenStretchCheckbox = AddCheckbox(WidescreenStretchText, WidescreenStretchHelp, ItemFont);
	// End:0xD3
	if(PlatformIsWindows())
	{
		TripleBufferCheckbox = AddCheckbox(TripleBufferText, TripleBufferHelp, ItemFont);
		OpenGLCheckbox = AddCheckbox(OpenGLText, OpenGLHelp, ItemFont);
	}
	BrightnessSlider = AddSlider(BrightnessText, BrightnessHelp, ItemFont, 2, 10);
	ContrastSlider = AddSlider(ContrastText, ContrastHelp, ItemFont, 0, 20);
	GammaSlider = AddSlider(GammaText, GammaHelp, ItemFont, 5, 25);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	ApplyChoice = AddChoice(ApplyText, ApplyHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
