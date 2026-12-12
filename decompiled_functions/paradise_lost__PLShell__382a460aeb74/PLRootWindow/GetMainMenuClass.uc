Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLRootWindow.GetMainMenuClass'
function GetMainMenuClass()
{
	local Class ReturnValue;

	// End:0x0E
	if(__NFUN_114__(GetGameSingle(), none))
	{
		return none;
	}
	// End:0x43
	if(__NFUN_281__('MainMenuShowingVirgin'))
	{
		MainMenuClass = Class<BaseMenuBig>(DynamicLoadObject(string(GetGameSingle().StartMenuName), Class'Core.Class'));		
	}
	else
	{
		MainMenuClass = Class<BaseMenuBig>(DynamicLoadObject(string(GetGameSingle().MainMenuName), Class'Core.Class'));
	}
	// End:0x8F
	if(__NFUN_130__(__NFUN_119__(MainMenuClass, none), __NFUN_119__(MainMenuClass, Class'shell.MenuMain')))
	{
		return MainMenuClass;		
	}
	else
	{
		return Class'PLShell.PLMenuMain';
	}
	return;
}
