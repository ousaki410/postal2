Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.CreateMenuContents'
function CreateMenuContents()
{
	local string Str;

	Str = P2RootWindow(Root).GetCountryCode();
	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_122__(Str, "RU"), __NFUN_122__(Str, "ZH")), __NFUN_122__(Str, "PL")))
	{
		bHasLocalizedAudio = true;
	}
	// End:0x66
	if(__NFUN_122__(Str, "PL"))
	{
		bPolishHack = true;
	}
	super.CreateMenuContents();
	AddTitle(AudioTitleText, TitleFont, TitleAlign);
	MusicSlider = AddSlider(MusicText, MusicHelp, ItemFont, 0, 10);
	EffectsSlider = AddSlider(EffectsText, EffectsHelp, ItemFont, 0, 10);
	// End:0xDE
	if(GetLevel().IsDemoBuild())
	{
		Str = OptionUnavailableInDemoHelpText;		
	}
	else
	{
		Str = AudioMemHelp;
	}
	DialogCombo = AddComboBox(DialogVarText, DialogVarHelp, ItemFont);
	AudioModeCombo = AddComboBox(AudioModeText, AudioModeHelp, ItemFont);
	ReverseStereoCheckbox = AddCheckbox(ReverseStereoText, ReverseStereoHelp, ItemFont);
	ShowSubMenu = P2Player(GetPlayerOwner()).bAllowSubs;
	// End:0x1B0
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
