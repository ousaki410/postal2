Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuCheats.CreateMenuContents'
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
	useinfo = AWGameSP(GetGameSingle());
	// End:0xE4
	if(__NFUN_129__(useinfo.DoMP1()))
	{
		CheatsText[4] = BlankText;
		CheatsHelp[4] = BlankText;
		CheatsText[5] = BlankText;
		CheatsHelp[5] = BlankText;
	}
	// End:0x114
	if(__NFUN_129__(useinfo.DoMP2()))
	{
		CheatsText[2] = BlankText;
		CheatsHelp[2] = BlankText;
	}
	// End:0x144
	if(__NFUN_129__(useinfo.DoMP3()))
	{
		CheatsText[3] = BlankText;
		CheatsHelp[3] = BlankText;
	}
	i = 0;
	J0x14B:

	// End:0x193 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		CheatsChoice[i] = AddChoice(CheatsText[i], CheatsHelp[i], ItemFont, ItemAlign);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14B;
	}
	// End:0x1CF
	if(__NFUN_129__(useinfo.DoMP1()))
	{
		CheatsChoice[4].bActive = false;
		CheatsChoice[5].bActive = false;
	}
	// End:0x1F7
	if(__NFUN_129__(useinfo.DoMP2()))
	{
		CheatsChoice[2].bActive = false;
	}
	// End:0x21F
	if(__NFUN_129__(useinfo.DoMP3()))
	{
		CheatsChoice[3].bActive = false;
	}
	NextChoice = AddChoice(NextText, "", ItemFont, TitleAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	GetPlayerOwner().ConsoleCommand("ForceSissy");
	return;
}
