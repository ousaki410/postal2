Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWRootWindow.NewGameMenuShowing.BeginState'
function BeginState()
{
	local string CurRes;

	bGameMenu = true;
	// End:0x39
	if(__NFUN_119__(P2GameInfoSingle(Root.GetLevel().Game), none))
	{
		CreateMenu(MenuGameClass);		
	}
	else
	{
		CreateMenu(MenuGameMPClass);
	}
	super.BeginState();
	return;
}
