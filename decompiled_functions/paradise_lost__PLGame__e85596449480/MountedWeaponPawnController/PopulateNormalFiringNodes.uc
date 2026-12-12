Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.PopulateNormalFiringNodes'
function PopulateNormalFiringNodes()
{
	local @NULL FiringNode;

	// End:0x4C
	foreach __NFUN_304__(Class'Engine.PathNode', FiringNode, MountedWeaponPawn.NormalFiringPathNodeTag)
	{
		// End:0x4B
		if(__NFUN_119__(FiringNode, none))
		{
			FiringPathNodes.Insert(FiringPathNodes.Length, 1);
			FiringPathNodes[__NFUN_147__(FiringPathNodes.Length, 1)] = FiringNode;
		}		
	}	
	return;
}
