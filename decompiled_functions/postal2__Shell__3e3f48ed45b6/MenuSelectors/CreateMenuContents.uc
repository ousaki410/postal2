Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(TitleText, TitleFont, TitleAlign);
	SelectorCheckbox = AddCheckbox(SelectorText, SelectorHelp, ItemFont);
	WSelectorCombo = AddComboBox(WSelectorText, WSelectorHelp, ItemFont);
	SelectorFullCheckbox = AddCheckbox(SelectorFullText, SelectorFullHelp, ItemFont);
	SelectorSwitchCheckbox = AddCheckbox(SelectorSwitchText, SelectorSwitchHelp, ItemFont);
	InvSelectorCheckbox = AddCheckbox(InvSelectorText, InvSelectorHelp, ItemFont);
	ISelectorCombo = AddComboBox(ISelectorText, ISelectorHelp, ItemFont);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
