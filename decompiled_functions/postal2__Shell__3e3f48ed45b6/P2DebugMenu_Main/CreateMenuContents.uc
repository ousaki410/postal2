Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.P2DebugMenu_Main.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(TitleText, TitleFont, TitleAlign);
	StartGameAW7 = AddChoice(StartAW7Text, StartAW7Help, ItemFont, 0);
	StartGameMF = AddChoice(StartMFText, StartMFHelp, ItemFont, 0);
	StartGameWeekend = AddChoice(StartWeekendText, StartWeekendHelp, ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	return;
}
