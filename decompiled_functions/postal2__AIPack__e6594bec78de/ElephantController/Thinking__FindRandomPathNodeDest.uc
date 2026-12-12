Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.Thinking.FindRandomPathNodeDest'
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
