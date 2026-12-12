Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuCheatsMore.CreateMenuContents'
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
	if(__NFUN_150__(i, 6))
	{
		CheatsChoice[i] = AddChoice(CheatsText[i], CheatsHelp[i], ItemFont, ItemAlign);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x8E;
	}
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	return;
}
