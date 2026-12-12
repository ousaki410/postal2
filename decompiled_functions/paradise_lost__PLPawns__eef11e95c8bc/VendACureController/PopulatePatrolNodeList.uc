Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.PopulatePatrolNodeList'
function PopulatePatrolNodeList()
{
	local int i;

	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	i = 0;
	J0x14:

	// End:0x7A [Loop If]
	if(__NFUN_150__(i, VendACure.PatrolNodeTags.Length))
	{
		TempNode = none;
		// End:0x6F
		foreach __NFUN_304__(Class'Engine.PathNode', TempNode, VendACure.PatrolNodeTags[i])
		{
			// End:0x6E
			if(__NFUN_119__(TempNode, none))
			{
				AddPatrolNode(TempNode);
			}			
		}		
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
