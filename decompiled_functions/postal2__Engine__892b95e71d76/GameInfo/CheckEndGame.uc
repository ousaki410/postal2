Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.CheckEndGame'
function CheckEndGame()
{
	local @NULL Winner;

	// End:0x2D
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), __NFUN_129__(GameRulesModifiers.CheckEndGame(Winner, Reason))))
	{
		return false;
	}
	P = Level.ControllerList;
	J0x41:

	// End:0x81 [Loop If]
	if(__NFUN_119__(P, none))
	{
		P.ClientGameEnded();
		P.GameHasEnded();
		P = P.nextController;
		// [Loop Continue]
		goto J0x41;
	}
	return true;
	return;
}
