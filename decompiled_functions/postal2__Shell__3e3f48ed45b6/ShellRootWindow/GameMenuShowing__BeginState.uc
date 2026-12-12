Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.GameMenuShowing.BeginState'
function BeginState()
{
	local Class GameMenuClass;

	bGameMenu = true;
	// End:0x79
	if(__NFUN_119__(P2GameInfoSingle(Root.GetLevel().Game), none))
	{
		GameMenuClass = Class<BaseMenuBig>(DynamicLoadObject(string(GetGameSingle().GameMenuName), Class'Core.Class'));
		// End:0x6B
		if(__NFUN_119__(GameMenuClass, none))
		{
			CreateMenu(GameMenuClass);			
		}
		else
		{
			CreateMenu(Class'Shell.MenuGame');
		}		
	}
	else
	{
		CreateMenu(Class'Shell.MenuGameMulti');
	}
	super.BeginState();
	return;
}
