Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PLHandsWeaponLeft.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	ControllerFOV = 0.0000000;
	// End:0x18
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	// End:0x68
	if(__NFUN_119__(PlayerOwner, none))
	{
		bPlayerOwner = true;
		hand = int(PlayerOwner.Handedness);
		// End:0x68
		if(__NFUN_154__(hand, 2))
		{
			return;
		}
	}
	// End:0xB9
	if(__NFUN_129__(bOverrideAutoFOV))
	{
		// End:0xB9
		if(__NFUN_181__(ControllerFOV, PlayerOwner.DefaultFOV))
		{
			DisplayFOV = __NFUN_175__(PlayerOwner.DefaultFOV, float(20));
			ControllerFOV = PlayerOwner.DefaultFOV;
		}
	}
	__NFUN_267__(__NFUN_215__(Instigator.Location, Instigator.CalcDrawOffset(self)));
	newRot = Instigator.GetViewRotation();
	// End:0x118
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
