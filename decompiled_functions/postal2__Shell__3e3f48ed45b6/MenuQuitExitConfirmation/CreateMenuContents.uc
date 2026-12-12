Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuQuitExitConfirmation.CreateMenuContents'
function CreateMenuContents()
{
	// End:0x17
	if(IsGameMenu())
	{
		ConfirmTitleText = QuitText;		
	}
	else
	{
		ConfirmTitleText = ExitText;
	}
	TitleFont = 6;
	TitleAlign = 2;
	AddTitle(ConfirmTitleText, TitleFont, TitleAlign);
	ItemFont = 6;
	ItemAlign = 2;
	YesChoice = AddChoice(YesText, "", ItemFont, ItemAlign, false);
	BackChoice = AddChoice(NoText, "", ItemFont, ItemAlign, true);
	return;
}
