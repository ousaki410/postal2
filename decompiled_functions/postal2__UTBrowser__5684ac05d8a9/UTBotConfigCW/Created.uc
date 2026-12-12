Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.Created'
function Created()
{
	local int S;

	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x76
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_231__("Error: UMenuBotConfigClientWindow without UMenuBotmatchClientWindow parent.");
	}
	AutoFillCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	AutoFillCheck.SetText(AutoFillText);
	AutoFillCheck.SetHelpText(AutoFillHelp);
	AutoFillCheck.SetFont(9);
	AutoFillCheck.bChecked = Class<DeathMatch>(BotmatchParent.GameClass).default.bAutoFillBots;
	__NFUN_184__(ControlOffset, ControlHeight);
	MinPlayersEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	MinPlayersEdit.SetText(MinPlayersText);
	MinPlayersEdit.SetHelpText(MinPlayersHelp);
	MinPlayersEdit.SetFont(9);
	MinPlayersEdit.SetNumericOnly(true);
	MinPlayersEdit.SetMaxLength(2);
	MinPlayersEdit.SetDelayedNotify(true);
	__NFUN_184__(ControlOffset, ControlHeight);
	SkillCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', ControlLeft, ControlOffset, ControlWidth, __NFUN_174__(ControlHeight, float(3))));
	SkillCombo.SetText(SkillText);
	SkillCombo.SetHelpText(SkillHelp);
	SkillCombo.SetFont(9);
	SkillCombo.SetButtons(true);
	SkillCombo.SetEditable(false);
	__NFUN_184__(ControlOffset, __NFUN_174__(ControlHeight, float(3)));
	AutoSkillCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	AutoSkillCheck.SetText(AutoSkillText);
	AutoSkillCheck.SetHelpText(AutoSkillHelp);
	AutoSkillCheck.SetFont(9);
	AutoSkillCheck.bChecked = Class<DeathMatch>(BotmatchParent.GameClass).default.bAdjustSkill;
	AutoSkillCheck.bActive = false;
	__NFUN_184__(ControlOffset, ControlHeight);
	BalanceCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	BalanceCheck.SetText(BalanceText);
	BalanceCheck.SetHelpText(BalanceHelp);
	BalanceCheck.SetFont(9);
	// End:0x3A6
	if(__NFUN_119__(Class<TeamGame>(BotmatchParent.GameClass), none))
	{
		BalanceCheck.bChecked = Class<TeamGame>(BotmatchParent.GameClass).default.bBalanceTeams;		
	}
	else
	{
		BalanceCheck.HideWindow();
	}
	__NFUN_184__(ControlOffset, ControlHeight);
	return;
}
