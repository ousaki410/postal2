Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Inventory.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	// End:0x26
	if(__NFUN_119__(Instigator, none))
	{
		DetachFromPawn(Instigator);
		Instigator.DeleteInventory(self);
	}
	SetDefaultDisplayProperties();
	Inventory = none;
	Instigator = none;
	StopAnimating();
	__NFUN_113__('None');
	P = __NFUN_278__(PickupClass,,, StartLocation);
	// End:0x6C
	if(__NFUN_114__(P, none))
	{
		__NFUN_279__();
		return;
	}
	P.InitDroppedPickupFor(self);
	P.Velocity = Velocity;
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	return;
}
