Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.Created'
function Created()
{
	local int Selection;

	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x60
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_231__(__NFUN_168__(string(self), "Error: Missing UMenuBotmatchClientWindow parent."));
	}
	GameCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	GameCombo.SetButtons(true);
	GameCombo.SetText(GameTypeText);
	GameCombo.SetHelpText(GameTypeHelp);
	GameCombo.SetFont(ControlFont);
	GameCombo.SetEditable(false);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 1.5000000));
	SummaryWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	SummaryWindow.bAutoScrollbar = true;
	SummaryWindow.bScrollOnResize = false;
	SummaryWindow.bTopCentric = true;
	ScreenshotWindow = UMenuScreenshotCW(CreateWindow(Class'UTBrowser.UMenuScreenshotCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	Selection = FillInGameCombo();
	BotmatchParent.GameType = Games[Selection];
	BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
	GameCombo.SetSelectedIndex(Selection);
	GameCombo.EditBoxWidth = 170.0000000;
	return;
}
