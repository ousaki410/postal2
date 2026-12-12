Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTTeamSettingsCWindow.Created'
function Created()
{
	local int FFS;

	Initialized = false;
	super.Created();
	Initialized = false;
	FFSlider = UWindowHSliderControl(CreateControl(Class'UWindow.UWindowHSliderControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	FFSlider.SetRange(0.0000000, 10.0000000, 1);
	FFS = int(__NFUN_171__(Class<TeamGame>(BotmatchParent.GameClass).default.FriendlyFireScale, float(10)));
	FFSlider.SetValue(float(FFS));
	FFSlider.SetText(__NFUN_112__(__NFUN_112__(__NFUN_112__(FFText, " ("), string(__NFUN_144__(FFS, 10))), "%)"));
	FFSlider.SetHelpText(FFHelp);
	FFSlider.SetFont(ControlFont);
	__NFUN_184__(ControlOffset, ControlHeight);
	Initialized = true;
	return;
}
