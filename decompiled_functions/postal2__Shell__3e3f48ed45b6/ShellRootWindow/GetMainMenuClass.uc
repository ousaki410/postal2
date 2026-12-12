Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.GetMainMenuClass'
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
	// End:0x7E
	if(__NFUN_119__(MainMenuClass, none))
	{
		return MainMenuClass;		
	}
	else
	{
		return Class'Shell.MenuMain';
	}
	return;
}
