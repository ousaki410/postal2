Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.IdleWaitFinished'
function IdleWaitFinished()
{
	// End:0x7C
	if(__NFUN_151__(PatrolNodes.Length, 1))
	{
		// End:0x44
		if(bPatrolDownList)
		{
			// End:0x32
			if(__NFUN_150__(PatrolNodePtr, __NFUN_147__(PatrolNodes.Length, 1)))
			{
				__NFUN_165__(PatrolNodePtr);				
			}
			else
			{
				bPatrolDownList = false;
				__NFUN_166__(PatrolNodePtr);
			}			
		}
		else
		{
			// End:0x59
			if(__NFUN_151__(PatrolNodePtr, 0))
			{
				__NFUN_166__(PatrolNodePtr);				
			}
			else
			{
				bPatrolDownList = true;
				__NFUN_165__(PatrolNodePtr);
			}
		}
		DestinationNode = PatrolNodes[PatrolNodePtr];		
	}
	else
	{
		DestinationNode = GetRandomPathNode(false);
	}
	// End:0x9E
	if(__NFUN_119__(DestinationNode, none))
	{
		__NFUN_113__('MoveToDestination');		
	}
	else
	{
		LogDebug("ERROR: Unable to determine DestinationNode");
	}
	return;
}
