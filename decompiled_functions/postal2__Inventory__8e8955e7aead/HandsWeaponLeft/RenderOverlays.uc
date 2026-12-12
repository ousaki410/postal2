Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.HandsWeaponLeft.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	ControllerFOV = 0.0000000;
	// End:0x25
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_129__(bDraw)))
	{
		return;
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	// End:0x75
	if(__NFUN_119__(PlayerOwner, none))
	{
		bPlayerOwner = true;
		hand = int(PlayerOwner.Handedness);
		// End:0x75
		if(__NFUN_154__(hand, 2))
		{
			return;
		}
	}
	// End:0x13C
	if(__NFUN_129__(bOverrideAutoFOV))
	{
		// End:0x13C
		if(__NFUN_181__(ControllerFOV, PlayerOwner.DefaultFOV))
		{
			ControllerFOV = PlayerOwner.DefaultFOV;
			Res = PlayerOwner.GetResolution();
			Aspect = __NFUN_172__(Res.X, Res.Y);
			// End:0x108
			if(__NFUN_178__(Aspect, 1.8000000))
			{
				DisplayFOV = __NFUN_174__(__NFUN_171__(23.0000000, Aspect), 36.3333321);				
			}
			else
			{
				DisplayFOV = __NFUN_174__(__NFUN_172__(-99.5555573, Aspect), 139.6666718);
				PlayerViewOffset.Z = __NFUN_175__(default.PlayerViewOffset.Z, float(2));
			}
		}
	}
	__NFUN_267__(__NFUN_215__(Instigator.Location, Instigator.CalcDrawOffset(self)));
	newRot = Instigator.GetViewRotation();
	// End:0x19B
	if(__NFUN_154__(hand, 0))
	{
		newRot.Roll = __NFUN_144__(2, default.Rotation.Roll);		
	}
	else
	{
		newRot.Roll = __NFUN_144__(default.Rotation.Roll, hand);
	}
	__NFUN_299__(newRot);
	Canvas.__NFUN_467__(self, false, true, DisplayFOV);
	return;
}
