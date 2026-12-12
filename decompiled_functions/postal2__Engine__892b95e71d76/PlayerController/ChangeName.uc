Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ChangeName'
function ChangeName()
{
	local string S;

	// End:0x1D
	if(__NFUN_151__(__NFUN_125__(S), 20))
	{
		S = __NFUN_128__(S, 20);
	}
	ReplaceText(S, " ", "_");
	Level.Game.ChangeName(self, S, true);
	return;
}
