Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMulti.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	bUpdate = false;
	TitleAlign = 0;
	ItemAlign = 0;
	AddTitle(MultiTitleText, TitleFont, TitleAlign);
	PlayerChoice = AddChoice(PlayerSetupText, PlayerSetupHelp, ItemFont, ItemAlign);
	JoinChoice = AddChoice(JoinText, JoinHelp, ItemFont, ItemAlign);
	HostChoice = AddChoice(HostText, HostHelp, ItemFont, ItemAlign);
	OpenChoice = AddChoice(OpenText, OpenHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	ShellRootWindow(Root).bLaunchedMultiplayer = true;
	GetPlayerOwner().PlayerReplicationInfo.SetPlayerName(MultiPlayerName);
	GetPlayerOwner().__NFUN_546__("Name", MultiPlayerName, true);
	GetPlayerOwner().__NFUN_546__("Class", MultiPlayerClass, true);
	GetPlayerOwner().__NFUN_546__("Team", GetPlayerOwner().GetDefaultURL("Team"), true);
	LoadValues();
	bUpdate = true;
	return;
}
