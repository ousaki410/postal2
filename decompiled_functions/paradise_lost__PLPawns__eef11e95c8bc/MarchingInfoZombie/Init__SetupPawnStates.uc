Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MarchingInfoZombie.Init.SetupPawnStates'
function SetupPawnStates()
{
	local @NULL checkpawn;

	lambc = PLZombieController(checkpawn.Controller);
	// End:0xAF
	if(__NFUN_114__(lambc, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "This MarchingInfo is intended only for use with PL Zombies! ===================================================================="));
		return;
	}
	// End:0xDE
	if(checkpawn.bCanEnterHomes)
	{
		lambc.FindHomeList(checkpawn.HomeTag);
	}
	lambc.FindPathList();
	checkpawn.SetMarching(true);
	lambc.__NFUN_113__('Thinking');
	lambc.__NFUN_113__('BeginMarching');
	return;
}
