Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuConnecting.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	TitleAlign = 2;
	ItemAlign = 2;
	AddTitle(ConnectingText, TitleFont, TitleAlign);
	Message1 = AddTextItem(Msg1, "", 5);
	Message1.bActive = false;
	Message1.Align = 2;
	Message1.ValueAlign = 2;
	Message2 = AddTextItem(Msg2, "", 5);
	Message2.bActive = false;
	Message2.Align = 2;
	Message2.ValueAlign = 2;
	CancelChoice = AddChoice(CancelText, "", ItemFont, ItemAlign, true);
	GetPlayerOwner().ClearProgressMessages();
	ShellRootWindow(Root).bLaunchedMultiplayer = true;
	InitialLevel = ShellRootWindow(Root).ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0x15E
	if(__NFUN_124__(__NFUN_234__(InitialLevel, 4), ".fuk"))
	{
		InitialLevel = __NFUN_128__(InitialLevel, __NFUN_147__(__NFUN_125__(InitialLevel), 4));
	}
	return;
}
