Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuRosterCW.Created'
function Created()
{
	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x69
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_231__("Error: UMenuRosterCW without UMenuBotmatchClientWindow parent.");
	}
	bUserChange = false;
	RosterRadioGroup = UWindowRadioGroup(CreateControl(Class'UWindow.UWindowRadioGroup', 0.0000000, 0.0000000, 0.0000000, 0.0000000));
	MapRosterRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	MapRosterRadio.SetText(MapRosterText);
	MapRosterRadio.SetHelpText(MapRosterHelp);
	MapRosterRadio.SetFont(ControlFont);
	MapRosterRadio.SetGroup(RosterRadioGroup);
	__NFUN_184__(ControlOffset, RadioHeight);
	PickRosterRadio = UWindowRadioButton(CreateControl(Class'UWindow.UWindowRadioButton', RadioLeft, ControlOffset, RadioWidth, RadioHeight));
	PickRosterRadio.SetText(PickRosterText);
	PickRosterRadio.SetHelpText(PickRosterHelp);
	PickRosterRadio.SetFont(ControlFont);
	PickRosterRadio.SetGroup(RosterRadioGroup);
	__NFUN_184__(ControlOffset, RadioHeight);
	// End:0x1DE
	if(Class<DeathMatch>(BotmatchParent.GameClass).default.bUsePickedRoster)
	{
		RosterRadioGroup.SetSelectedButton(PickRosterRadio);		
	}
	else
	{
		RosterRadioGroup.SetSelectedButton(MapRosterRadio);
	}
	__NFUN_184__(ControlOffset, float(10));
	RosterLabel = UWindowLabelControl(CreateControl(Class'UWindow.UWindowLabelControl', 0.0000000, ControlOffset, 0.0000000, LabelHeight));
	RosterLabel.SetText(RosterText);
	RosterLabel.SetFont(ControlFont);
	__NFUN_184__(ControlOffset, LabelHeight);
	RosterCombo = UWindowComboControl(CreateControl(Class'UWindow.UWindowComboControl', 0.0000000, ControlOffset, 0.0000000, ComboHeight));
	RosterCombo.SetHelpText(RosterHelp);
	RosterCombo.SetFont(ControlFont);
	RosterCombo.SetButtons(true);
	RosterCombo.SetEditable(false);
	Class'MultiBase.MpTeamInfo'.static.FillComboWithCompatibleTeams(GetPlayerOwner(), RosterCombo, "", false);
	SetComboSelection(RosterCombo, Class<DeathMatch>(BotmatchParent.GameClass).default.PickedRoster);
	__NFUN_184__(ControlOffset, __NFUN_174__(ComboHeight, float(10)));
	RosterBanner = UMenuTeamBannerWindow(CreateWindow(Class'UTBrowser.UMenuTeamBannerWindow', 0.0000000, ControlOffset, 0.0000000, 0.0000000));
	RosterDescription = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	RosterDescription.bAutoScrollbar = true;
	RosterDescription.bScrollOnResize = false;
	RosterDescription.bTopCentric = true;
	UpdateRosterPickingControls();
	UpdateRoster();
	__NFUN_184__(ControlOffset, __NFUN_174__(LabelHeight, ComboHeight));
	bUserChange = true;
	return;
}
