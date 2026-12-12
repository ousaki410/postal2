Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGame.LaunchDebugMenu'
function LaunchDebugMenu()
{
	local @NULL GameInfo;

	GameInfo = GetPlayerOwner().Level.Game;
	// End:0x3C
	if(__NFUN_119__(AWPGameInfo(GameInfo), none))
	{
		GoToMenu(Class'Shell.P2DebugMenu_AWP');		
	}
	else
	{
		// End:0x5A
		if(__NFUN_119__(GameSinglePlayer(GameInfo), none))
		{
			GoToMenu(Class'Shell.P2DebugMenu_P2');			
		}
		else
		{
			// End:0x78
			if(__NFUN_119__(AWGameSP(GameInfo), none))
			{
				GoToMenu(Class'Shell.P2DebugMenu_AW');				
			}
			else
			{
				GoToMenu(Class'Shell.P2DebugMenu_AWP');
			}
		}
	}
	return;
}
