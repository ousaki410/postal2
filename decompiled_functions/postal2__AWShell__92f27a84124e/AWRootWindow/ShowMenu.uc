Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWRootWindow.ShowMenu'
function ShowMenu()
{
	local string CurrentLevel;

	// End:0x13
	if(__NFUN_129__(bPrecache))
	{
		bVirgin = false;
	}
	CurrentLevel = ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0x64
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0x7F
	if(__NFUN_124__(CurrentLevel, GetStartupMap()))
	{
		bGameMenu = false;		
	}
	else
	{
		bGameMenu = true;
	}
	// End:0x9A
	if(bGameMenu)
	{
		__NFUN_113__('NewGameMenuShowing');		
	}
	else
	{
		__NFUN_113__('NewMainMenuShowing');
	}
	return;
}
