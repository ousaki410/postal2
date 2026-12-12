Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLDebugMenuMain.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super(ShellMenuCW).CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(TitleText, TitleFont, TitleAlign);
	WarpChoice = AddChoice(WarpText, WarpHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	FPSPlayer(GetPlayerOwner()).ForceDebugMenu();
	return;
}
