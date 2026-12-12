Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.CreateMenuContents'
function CreateMenuContents()
{
	local string Str;

	super.CreateMenuContents();
	TitleAlign = 2;
	ItemAlign = 0;
	// End:0x37
	if(IsGameMenu())
	{
		AddTitle(PlayerChangeText, TitleFont, TitleAlign);		
	}
	else
	{
		AddTitle(PlayerSetupText, TitleFont, TitleAlign);
	}
	// End:0x73
	if(IsGameMenu())
	{
		NameBox = AddEditBox(NameChangeText, NameChangeHelp, ItemFont);		
	}
	else
	{
		NameBox = AddEditBox(NameSetupText, NameSetupHelp, ItemFont);
	}
	NameBox.EditBox.Font = 1;
	// End:0xCE
	if(IsGameMenu())
	{
		CharacterCombo = AddComboBox(CharacterChangeText, CharacterChangeHelp, ItemFont);		
	}
	else
	{
		CharacterCombo = AddComboBox(CharacterSetupText, CharacterSetupHelp, ItemFont);
	}
	CharacterCombo.SetButtons(true);
	CharacterWindow = AddCharacterWindow(160.0000000);
	// End:0x14D
	if(IsGameMenu())
	{
		// End:0x14A
		if(GetPlayerOwner().GameReplicationInfo.bTeamGame)
		{
			TeamCombo = AddComboBox(TeamChangeText, TeamChangeHelp, ItemFont);
		}		
	}
	else
	{
		TeamCombo = AddComboBox(TeamSetupText, TeamSetupHelp, ItemFont);
	}
	// End:0x183
	if(__NFUN_119__(TeamCombo, none))
	{
		TeamCombo.SetButtons(true);
	}
	ConnectionCombo = AddComboBox(ConnectionText, ConnectionHelp, ItemFont);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	// End:0x20D
	if(IsGameMenu())
	{
		// End:0x1F8
		if(__NFUN_129__(GetPlayerOwner().GameReplicationInfo.bTeamGame))
		{
			AddItem(none, BackChoice.WinHeight);
		}
		AddItem(none, BackChoice.WinHeight);
	}
	LoadValues();
	ResolutionChanged(Root.RealWidth, Root.RealHeight);
	bAllowChangedEvents = true;
	return;
}
