Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pickup.Pickup.ValidTouch'
function ValidTouch()
{
	local @NULL Other;

	// End:0x48
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Pawn(Other), none), __NFUN_129__(Pawn(Other).bCanPickupInventory)), __NFUN_152__(Pawn(Other).Health, 0)))
	{
		return false;
	}
	// End:0x65
	if(__NFUN_129__(__NFUN_548__(Other.Location, Location)))
	{
		return false;
	}
	// End:0xA3
	if(Level.Game.PickupQuery(Pawn(Other), self))
	{
		TriggerEvent(Event, self, Pawn(Other));
		return true;
	}
	return false;
	return;
}
