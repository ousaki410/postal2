Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_AW.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(TitleText, TitleFont, TitleAlign);
	MondayChoice = AddChoice(MondayText, MondayHelp, ItemFont, ItemAlign);
	TuesdayChoice = AddChoice(TuesdayText, TuesdayHelp, ItemFont, ItemAlign);
	MondayChoice2 = AddChoice(MondayText2, MondayHelp2, ItemFont, ItemAlign);
	TuesdayChoice2 = AddChoice(TuesdayText2, TuesdayHelp2, ItemFont, ItemAlign);
	WarpChoice = AddChoice(WarpText, WarpHelp, ItemFont, ItemAlign);
	ResetCopsChoice = AddChoice(ResetCopsText, ResetCopsHelp, ItemFont, ItemAlign);
	LoadoutChoice = AddChoice(LoadoutText, LoadoutHelp, ItemFont, ItemAlign);
	DisableDebugChoice = AddChoice(DisableDebugText, DisableDebugHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	FPSPlayer(GetPlayerOwner()).ForceDebugMenu();
	return;
}
