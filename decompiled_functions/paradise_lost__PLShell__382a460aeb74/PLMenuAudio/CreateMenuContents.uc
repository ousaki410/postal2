Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.CreateMenuContents'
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
