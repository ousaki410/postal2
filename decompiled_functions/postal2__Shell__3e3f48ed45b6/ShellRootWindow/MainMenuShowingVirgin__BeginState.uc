Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.MainMenuShowingVirgin.BeginState'
function BeginState()
{
	local Class MainMenuClass;

	bGameMenu = false;
	// End:0x7E
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bShowedEULA), __NFUN_119__(P2GameInfo(Root.GetLevel().Game), none)), __NFUN_123__(P2GameInfo(Root.GetLevel().Game).GetIssuedTo(), "")))
	{
		bShowedEULA = true;
		CreateMenu(Class'Shell.MenuEula');		
	}
	else
	{
		CreateMenu(GetMainMenuClass());
	}
	// End:0x9D
	if(__NFUN_129__(bMainMenuShownViaESC))
	{
		bDontPauseOrUnPause = true;
	}
	super.BeginState();
	bDontPauseOrUnPause = false;
	return;
}
