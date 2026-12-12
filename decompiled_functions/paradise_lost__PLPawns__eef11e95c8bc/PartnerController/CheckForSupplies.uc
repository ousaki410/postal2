Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.CheckForSupplies'
function CheckForSupplies()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return none;
	}
	// End:0x6E
	foreach __NFUN_312__(Class'Engine.Pickup', P, SupplySearchRadius, Pawn.Location)
	{
		// End:0x6D
		if(__NFUN_130__(__NFUN_119__(P, none), IsPotentialPickup(P)))
		{
			PickupList.Insert(PickupList.Length, 1);
			PickupList[__NFUN_147__(PickupList.Length, 1)] = P;
		}		
	}	
	// End:0x7D
	if(__NFUN_154__(PickupList.Length, 0))
	{
		return none;
	}
	ClosestIndex = 0;
	ClosestDistance = __NFUN_225__(__NFUN_216__(PickupList[0].Location, Pawn.Location));
	i = 1;
	J0xB3:

	// End:0x134 [Loop If]
	if(__NFUN_150__(i, PickupList.Length))
	{
		// End:0x12A
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(PickupList[i].Location, Pawn.Location)), ClosestDistance))
		{
			ClosestIndex = i;
			ClosestDistance = __NFUN_225__(__NFUN_216__(PickupList[i].Location, Pawn.Location));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB3;
	}
	return PickupList[ClosestIndex];
	return;
}
