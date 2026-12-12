Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.PopulateNormalFiringNodes'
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
