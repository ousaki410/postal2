Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuUpgrade.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	UpgradeString[0] = Localize("General", "Upgrade", "Engine");
	UpgradeQuestion[0] = Localize("General", "UpgradeQuestion", "Engine");
	UpgradeURL = Localize("General", "UpgradeURL", "Engine");
	TitleAlign = 2;
	ItemAlign = 2;
	UpgradeControl = AddWrappedTextItem(UpgradeString, __NFUN_171__(40.0000000, float(2)), 2, ItemAlign);
	UpgradeQuestionControl = AddWrappedTextItem(UpgradeQuestion, __NFUN_171__(30.0000000, float(2)), 1, ItemAlign);
	UpgradeChoice = AddChoice(UpgradeText, "", ItemFont, ItemAlign, false);
	CancelChoice = AddChoice(CancelText, "", ItemFont, ItemAlign, true);
	GetPlayerOwner().ClearProgressMessages();
	ShellRootWindow(Root).bLaunchedMultiplayer = true;
	return;
}
