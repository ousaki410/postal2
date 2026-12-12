Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceWizard.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	Msg2.Insert(0, 14);
	i = 0;
	J0x10:

	// End:0x41 [Loop If]
	if(__NFUN_150__(i, Msg2.Length))
	{
		Msg2[i] = Msg[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x10;
	}
	super.CreateMenuContents();
	AddTitle(TitleText, 5, 0);
	ItemAlign = 0;
	TextItem = AddWrappedTextItem(Msg2, 340.0000000, 4, ItemAlign);
	TextItem.SetTextColor(HintColor);
	YesChoice = AddChoice(YesText, "", 5, ItemAlign);
	BackChoice = AddChoice(NoText, "", 5, ItemAlign, true);
	return;
}
