Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.BuildPatrolPath'
function BuildPatrolPath()
{
	local @NULL newnode;

	// End:0x72
	foreach __NFUN_304__(Class'Engine.PathNode', newnode)
	{
		i = 0;
		J0x17:

		// End:0x71 [Loop If]
		if(__NFUN_150__(i, PatrolTags.Length))
		{
			// End:0x67
			if(__NFUN_254__(PatrolTags[i], newnode.Tag))
			{
				PatrolNodes.Insert(PatrolNodes.Length, 1);
				PatrolNodes[__NFUN_147__(PatrolNodes.Length, 1)] = newnode;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17;
		}		
	}	
	return;
}
