Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWRootWindow.NewMainMenuShowing.BeginState'
function BeginState()
{
	bGameMenu = false;
	// End:0x7E
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bShowedEULA), __NFUN_119__(P2GameInfo(Root.GetLevel().Game), none)), __NFUN_123__(P2GameInfo(Root.GetLevel().Game).GetIssuedTo(), "")))
	{
		bShowedEULA = true;
		CreateMenu(Class'shell.MenuEula');		
	}
	else
	{
		CreateMenu(MenuMainClass);
	}
	// End:0x9C
	if(__NFUN_129__(bMainMenuShownViaESC))
	{
		bDontPauseOrUnPause = true;
	}
	super.BeginState();
	bDontPauseOrUnPause = false;
	return;
}
