Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.catinv.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	aClass = Class<AnimalPawn>(DynamicLoadObject("People.CatPawn", Class'Core.Class'));
	DropSpot = Instigator.Location;
	Rot = Vector(Instigator.Rotation);
	DropSpot = __NFUN_215__(__NFUN_212__(Rot, float(100)), DropSpot);
	__NFUN_184__(DropSpot.Z, Instigator.CollisionHeight);
	ThrowMe = __NFUN_278__(aClass,,, DropSpot);
	// End:0xA4
	if(__NFUN_114__(ThrowMe, none))
	{
		return;
	}
	ThrowMe.Instigator = Instigator;
	ThrowMe.AlertPredator();
	// End:0x17D
	if(bThrowIndividually)
	{
		AddController(ThrowMe);
		ReduceAmount(1, NewSkin,, IsTainted);
		// End:0x109
		if(__NFUN_155__(IsTainted, 0))
		{
			ThrowMe.bHighOnCatnip = true;
		}
		AnimalController(ThrowMe.Controller).GotoStateSave('FallingFar');
		ThrowMe.Velocity = __NFUN_213__(ThrowMe.GroundSpeed, __NFUN_226__(Velocity));
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		ThrowMe.Skins[0] = NewSkin;		
	}
	else
	{
		// End:0x1D4
		if(__NFUN_180__(Amount, float(0)))
		{
			// End:0x1B0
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
			__NFUN_279__();
		}
	}
	return;
}
