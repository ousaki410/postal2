Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.GetClosestPathnode'
function GetClosestPathnode()
{
	local @NULL Other;

	// End:0x54
	foreach __NFUN_304__(Class'Engine.PathNode', PathNode)
	{
		// End:0x31
		if(__NFUN_130__(__NFUN_129__(bAllowHomeNodes), __NFUN_119__(HomeNode(PathNode), none)))
		{
			continue;			
		}
		PathNodeList.Insert(PathNodeList.Length, 1);
		PathNodeList[__NFUN_147__(PathNodeList.Length, 1)] = PathNode;		
	}	
	closest = -1;
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x72:

	// End:0xDD [Loop If]
	if(__NFUN_150__(i, PathNodeList.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(PathNodeList[i].Location, Other.Location));
		// End:0xD3
		if(__NFUN_176__(Distance, ClosestDistance))
		{
			ClosestDistance = Distance;
			closest = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x72;
	}
	// End:0xF1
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
