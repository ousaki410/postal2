Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.GetFiringPathNode'
function GetFiringPathNode()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return none;
	}
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x1F:

	// End:0x90 [Loop If]
	if(__NFUN_150__(i, FiringPathNodes.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(Enemy.Location, FiringPathNodes[i].Location));
		// End:0x86
		if(__NFUN_176__(Distance, ClosestDistance))
		{
			ClosestFiringNode = FiringPathNodes[i];
			ClosestDistance = Distance;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F;
	}
	return;
}
