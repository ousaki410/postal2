Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLDebugMenu.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(TitleText, TitleFont, TitleAlign);
	MondayChoice = AddChoice(MondayText, MondayHelp, ItemFont, ItemAlign);
	TuesdayChoice = AddChoice(TuesdayText, TuesdayHelp, ItemFont, ItemAlign);
	WednesdayChoice = AddChoice(WednesdayText, WednesdayHelp, ItemFont, ItemAlign);
	ThursdayChoice = AddChoice(ThursdayText, ThursdayHelp, ItemFont, ItemAlign);
	FridayChoice = AddChoice(FridayText, FridayHelp, ItemFont, ItemAlign);
	ShowdownChoice = AddChoice(ShowdownText, ShowdownHelp, ItemFont, ItemAlign);
	ApocalypseChoice = AddChoice(ApocalypseText, ApocalypseHelp, ItemFont, ItemAlign);
	MondayChoice2 = AddChoice(MondayText2, MondayHelp2, ItemFont, ItemAlign);
	TuesdayChoice2 = AddChoice(TuesdayText2, TuesdayHelp2, ItemFont, ItemAlign);
	WednesdayChoice2 = AddChoice(WednesdayText2, WednesdayHelp2, ItemFont, ItemAlign);
	ThursdayChoice2 = AddChoice(ThursdayText2, ThursdayHelp2, ItemFont, ItemAlign);
	FridayChoice2 = AddChoice(FridayText2, FridayHelp2, ItemFont, ItemAlign);
	ShowdownChoice2 = AddChoice(ShowdownText2, ShowdownHelp2, ItemFont, ItemAlign);
	ApocalypseChoice2 = AddChoice(ApocalypseText2, ApocalypseHelp2, ItemFont, ItemAlign);
	WarpChoice = AddChoice(WarpText, WarpHelp, ItemFont, ItemAlign);
	CompleteTodaysErrandsChoice = AddChoice(CompleteTodaysErrandsText, CompleteTodaysErrandsHelp, ItemFont, ItemAlign);
	ResetCopsChoice = AddChoice(ResetCopsText, ResetCopsHelp, ItemFont, ItemAlign);
	LoadoutChoice = AddChoice(LoadoutText, LoadoutHelp, ItemFont, ItemAlign);
	DisableDebugChoice = AddChoice(DisableDebugText, DisableDebugHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	FPSPlayer(GetPlayerOwner()).ForceDebugMenu();
	return;
}
