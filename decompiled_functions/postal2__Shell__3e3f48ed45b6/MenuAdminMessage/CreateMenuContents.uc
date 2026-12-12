Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminMessage.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	TitleAlign = 2;
	ItemAlign = 2;
	AddTitle(AdminMessageText, TitleFont, TitleAlign);
	MessageControl = AddEditBox("", "", ItemFont);
	__NFUN_184__(MessageControl.EditBoxWidth, float(160));
	MessageControl.WinLeft = __NFUN_172__(__NFUN_175__(__NFUN_174__(__NFUN_175__(WinWidth, MessageControl.WinWidth), MessageControl.EditBoxWidth), float(30)), float(2));
	SayChoice = AddChoice(SayText, "", ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}
