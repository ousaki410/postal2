Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.GetRandomPathNode'
function GetRandomPathNode()
{
	local bool bAllowHomeNodes;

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
	return PathNodeList[__NFUN_167__(PathNodeList.Length)];
	return;
}
