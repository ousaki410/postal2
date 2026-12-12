Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControls.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(ControlsTitleText, TitleFont, TitleAlign);
	MovementChoice = AddChoice(MovementControlsText, MovementControlsHelp, ItemFont, ItemAlign);
	ActionsChoice = AddChoice(ActionsControlsText, ActionsControlsHelp, ItemFont, ItemAlign);
	WeaponChoice = AddChoice(WeaponControlsText, WeaponControlsHelp, ItemFont, ItemAlign);
	WeaponChoice2 = AddChoice(WeaponControlsText2, WeaponControlsHelp2, ItemFont, ItemAlign);
	InvChoice = AddChoice(InvControlsText, InvControlsHelp, ItemFont, ItemAlign);
	MiscChoice = AddChoice(MiscControlsText, MiscControlsHelp, ItemFont, ItemAlign);
	// End:0x10D
	if(Class'Shell.MenuMain'.default.bShowMP)
	{
		MultiChoice = AddChoice(MultiControlsText, MiscControlsHelp, ItemFont, ItemAlign);
	}
	GamepadChoice = AddChoice(GamepadControlsText, GamepadControlsHelp, ItemFont, ItemAlign);
	GamepadChoice2 = AddChoice(GamepadControlsText2, GamepadControlsHelp2, ItemFont, ItemAlign);
	InputChoice = AddChoice(InputText, InputHelp, ItemFont, ItemAlign);
	H2PChoice = AddChoice(H2PText, H2PHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}
