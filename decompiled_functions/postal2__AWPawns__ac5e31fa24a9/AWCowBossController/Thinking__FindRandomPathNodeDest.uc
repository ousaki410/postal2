Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.Thinking.FindRandomPathNodeDest'
function FindRandomPathNodeDest()
{
	local @NULL ReturnValue;

	// End:0x68
	if(__NFUN_119__(PathList.Node, none))
	{
		usenode = FindRandomNode(PathList.Node, PathList.Length);
		// End:0x68
		if(__NFUN_132__(__NFUN_119__(__NFUN_517__(usenode), none), __NFUN_548__(usenode.Location, MyPawn.Location)))
		{
			return usenode;
		}
	}
	return none;
	return;
}
