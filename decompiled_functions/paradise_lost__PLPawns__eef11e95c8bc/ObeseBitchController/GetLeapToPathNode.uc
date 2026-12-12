Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.GetLeapToPathNode'
function GetLeapToPathNode()
{
	local @NULL ReturnValue;

	// End:0x38
	foreach __NFUN_304__(Class'Engine.PathNode', PathNode, LedgeNodeTag)
	{
		PathNodeList.Insert(PathNodeList.Length, 1);
		PathNodeList[__NFUN_147__(PathNodeList.Length, 1)] = PathNode;		
	}	
	closest = -1;
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x56:

	// End:0xC1 [Loop If]
	if(__NFUN_150__(i, PathNodeList.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(PathNodeList[i].Location, PostalDude.Location));
		// End:0xB7
		if(__NFUN_176__(Distance, ClosestDistance))
		{
			ClosestDistance = Distance;
			closest = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x56;
	}
	// End:0xD5
	if(__NFUN_154__(closest, -1))
	{
		return none;		
	}
	else
	{
		return PathNodeList[closest];
	}
	return;
}
