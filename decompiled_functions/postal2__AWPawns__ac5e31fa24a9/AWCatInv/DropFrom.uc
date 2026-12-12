Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCatInv.DropFrom'
function DropFrom()
{
	local @NULL StartLocation;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " drop from "), DropCatClassStr));
	aClass = Class<AnimalPawn>(DynamicLoadObject(DropCatClassStr, Class'Core.Class'));
	DropSpot = Instigator.Location;
	Rot = Vector(Instigator.Rotation);
	DropSpot = __NFUN_215__(__NFUN_212__(Rot, float(100)), DropSpot);
	__NFUN_184__(DropSpot.Z, Instigator.CollisionHeight);
	ThrowMe = __NFUN_278__(aClass,,, DropSpot);
	// End:0xB4
	if(__NFUN_114__(ThrowMe, none))
	{
		return;
	}
	ThrowMe.Instigator = Instigator;
	ThrowMe.AlertPredator();
	// End:0x16B
	if(bThrowIndividually)
	{
		AddController(ThrowMe);
		AWCatController(ThrowMe.Controller).ThrownToGround(Instigator);
		ThrowMe.Velocity = __NFUN_213__(ThrowMe.GroundSpeed, __NFUN_226__(Velocity));
		Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		ReduceAmount(1, NewSkin);
		ThrowMe.Skins[0] = NewSkin;		
	}
	else
	{
		// End:0x1C2
		if(__NFUN_180__(Amount, float(0)))
		{
			// End:0x19E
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
