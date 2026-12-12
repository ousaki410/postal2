Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuCheats.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(CheatsTitleText, TitleFont, TitleAlign);
	CheatsExplainChoice = AddChoice(CheatsExplainText, "", ItemFont, TitleAlign);
	CheatsExplainChoice.bActive = false;
	CheatsExplainChoice2 = AddChoice(CheatsExplainText2, "", ItemFont, TitleAlign);
	CheatsExplainChoice2.bActive = false;
	i = 0;
	J0x8E:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, 20))
	{
		CheatsChoice[i] = AddChoice(CheatsText[i], CheatsHelp[i], ItemFont, ItemAlign);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x8E;
	}
	NextChoice = AddChoice(NextText, "", ItemFont, TitleAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	GetPlayerOwner().ConsoleCommand("ForceSissy");
	return;
}
