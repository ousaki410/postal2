Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuTeamsCW.Created'
function Created()
{
	local float TeamsTop;

	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x68
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_231__("Error: UMenuTeamsCW without UMenuBotmatchClientWindow parent.");
	}
	bUserChange = false;
	TeamRadioGroup = UWindowRadioGroup(CreateControl(Class'UWindow.UWindowRadioGroup', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	RandomTeamsRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	RandomTeamsRadio.SetText(RandomTeamsText);
	RandomTeamsRadio.SetHelpText(RandomTeamsHelp);
	RandomTeamsRadio.SetFont(ControlFont);
	RandomTeamsRadio.SetGroup(TeamRadioGroup);
	__NFUN_184__(ControlOffset, RadioHeight);
	MapTeamsRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	MapTeamsRadio.SetText(MapTeamsText);
	MapTeamsRadio.SetHelpText(MapTeamsHelp);
	MapTeamsRadio.SetFont(ControlFont);
	MapTeamsRadio.SetGroup(TeamRadioGroup);
	__NFUN_184__(ControlOffset, RadioHeight);
	PickTeamsRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	PickTeamsRadio.SetText(PickTeamsText);
	PickTeamsRadio.SetHelpText(PickTeamsHelp);
	PickTeamsRadio.SetFont(ControlFont);
	PickTeamsRadio.SetGroup(TeamRadioGroup);
	__NFUN_184__(ControlOffset, RadioHeight);
	// End:0x265
	if(__NFUN_154__(Class<TeamGame>(BotmatchParent.GameClass).default.TeamSelectionMode, 0))
	{
		TeamRadioGroup.SetSelectedButton(RandomTeamsRadio);		
	}
	else
	{
		// End:0x29E
		if(__NFUN_154__(Class<TeamGame>(BotmatchParent.GameClass).default.TeamSelectionMode, 1))
		{
			TeamRadioGroup.SetSelectedButton(PickTeamsRadio);			
		}
		else
		{
			TeamRadioGroup.SetSelectedButton(MapTeamsRadio);
		}
	}
	__NFUN_184__(ControlOffset, float(10));
	TeamsTop = ControlOffset;
	T1Label = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, ControlOffset, 0.0000000, LabelHeight));
	T1Label.SetText(T1Text);
	T1Label.SetFont(ControlFont);
	__NFUN_184__(ControlOffset, LabelHeight);
	T1Combo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 0.0000000, ControlOffset, 0.0000000, ComboHeight));
	T1Combo.SetHelpText(T1Help);
	T1Combo.SetFont(ControlFont);
	T1Combo.SetButtons(true);
	T1Combo.SetEditable(false);
	Class'MultiBase.MpTeamInfo'.static.FillComboWithCompatibleTeams(GetPlayerOwner(), T1Combo, "", true);
	SetComboSelection(T1Combo, Class<TeamGame>(BotmatchParent.GameClass).default.PickedRedTeam);
	__NFUN_184__(ControlOffset, __NFUN_174__(ComboHeight, float(10)));
	T1Banner = UMenuTeamBannerWindow(CreateWindow(Class'UTBrowser.UMenuTeamBannerWindow', 0.0000000, ControlOffset, 0.0000000, 0.0000000));
	T1Description = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	T1Description.bAutoScrollbar = true;
	T1Description.bScrollOnResize = false;
	T1Description.bTopCentric = true;
	ControlOffset = TeamsTop;
	T2Label = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, ControlOffset, 0.0000000, LabelHeight));
	T2Label.SetText(T2Text);
	T2Label.SetFont(ControlFont);
	__NFUN_184__(ControlOffset, LabelHeight);
	T2Combo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 0.0000000, ControlOffset, 0.0000000, ComboHeight));
	T2Combo.SetHelpText(T2Help);
	T2Combo.SetFont(ControlFont);
	T2Combo.SetButtons(true);
	T2Combo.SetEditable(false);
	Class'MultiBase.MpTeamInfo'.static.FillComboWithCompatibleTeams(GetPlayerOwner(), T2Combo, T1Combo.GetValue2(), true);
	SetComboSelection(T2Combo, Class<TeamGame>(BotmatchParent.GameClass).default.PickedBlueTeam);
	__NFUN_184__(ControlOffset, __NFUN_174__(ComboHeight, float(10)));
	T2Banner = UMenuTeamBannerWindow(CreateWindow(Class'UTBrowser.UMenuTeamBannerWindow', 0.0000000, ControlOffset, 0.0000000, 0.0000000));
	T2Description = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	T2Description.bAutoScrollbar = true;
	T2Description.bScrollOnResize = false;
	T2Description.bTopCentric = true;
	UpdateTeamPickingControls();
	UpdateTeams();
	__NFUN_184__(ControlOffset, __NFUN_174__(LabelHeight, ComboHeight));
	bUserChange = true;
	return;
}
