Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ExpansionMenuStart.QuitGameNow'
function QuitGameNow()
{
	local Class UseClass;

	UseClass = Class'GameTypes.AWPGameInfo';
	StartGameURL = __NFUN_112__(UseClass.default.MainMenuURL, "?Game=GameTypes.AWPGameInfo");
	p2p = GetGameSingle().GetPlayer();
	GetGameSingle().SendPlayerTo(p2p, StartGameURL);
	HideMenu();
	return;
}
