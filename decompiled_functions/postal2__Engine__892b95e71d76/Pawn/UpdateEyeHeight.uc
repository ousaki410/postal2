Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.UpdateEyeHeight'
event UpdateEyeHeight()
{
	local float DeltaTime;

	// End:0x18
	if(__NFUN_114__(Controller, none))
	{
		EyeHeight = 0.0000000;
		return;
	}
	// End:0x36
	if(bTearOff)
	{
		EyeHeight = 0.0000000;
		bUpdateEyeheight = false;
		return;
	}
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Location, __NFUN_213__(__NFUN_174__(__NFUN_174__(CollisionHeight, 35.0000000), float(14)), vect(0.0000000, 0.0000000, 1.0000000))), __NFUN_215__(Location, __NFUN_213__(CollisionHeight, vect(0.0000000, 0.0000000, 1.0000000))), true);
	// End:0xAD
	if(__NFUN_114__(HitActor, none))
	{
		MaxEyeHeight = __NFUN_174__(CollisionHeight, 35.0000000);		
	}
	else
	{
		MaxEyeHeight = __NFUN_175__(__NFUN_175__(HitLocation.Z, Location.Z), float(14));
	}
	smooth = __NFUN_244__(1.0000000, __NFUN_172__(__NFUN_171__(10.0000000, DeltaTime), Level.TimeDilation));
	// End:0x182
	if(Controller.WantsSmoothedView())
	{
		OldEyeHeight = EyeHeight;
		EyeHeight = __NFUN_246__(__NFUN_174__(__NFUN_171__(__NFUN_174__(__NFUN_175__(EyeHeight, Location.Z), OldZ), __NFUN_175__(float(1), smooth)), __NFUN_171__(BaseEyeHeight, smooth)), __NFUN_171__(-0.5000000, CollisionHeight), __NFUN_174__(CollisionHeight, __NFUN_246__(__NFUN_175__(OldZ, Location.Z), 0.0000000, 35.0000000)));		
	}
	else
	{
		bJustLanded = false;
		EyeHeight = __NFUN_174__(__NFUN_171__(EyeHeight, __NFUN_175__(float(1), smooth)), __NFUN_171__(BaseEyeHeight, smooth));
	}
	Controller.AdjustView(DeltaTime);
	return;
}
