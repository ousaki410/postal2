Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	DrawCrossHair(Canvas);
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
	// End:0x1A7
	if(__NFUN_130__(__NFUN_130__(bMuzzleFlash, bDrawMuzzleFlash), __NFUN_119__(MFTexture, none)))
	{
		// End:0xBA
		if(__NFUN_129__(bSetFlashTime))
		{
			bSetFlashTime = true;
			FlashTime = __NFUN_174__(Level.TimeSeconds, FlashLength);			
		}
		else
		{
			// End:0xE2
			if(__NFUN_176__(FlashTime, Level.TimeSeconds))
			{
				bMuzzleFlash = false;
				bDynamicLight = false;
			}
		}
		// End:0x1A4
		if(bMuzzleFlash)
		{
			ScaledFlash = __NFUN_172__(__NFUN_171__(__NFUN_171__(__NFUN_171__(0.5000000, MuzzleFlashSize), MuzzleScale), Canvas.ClipX), 640.0000000);
			Canvas.SetPos(__NFUN_174__(__NFUN_175__(__NFUN_171__(0.5000000, Canvas.ClipX), ScaledFlash), __NFUN_171__(__NFUN_171__(Canvas.ClipX, float(hand)), FlashOffsetX)), __NFUN_174__(__NFUN_175__(__NFUN_171__(0.5000000, Canvas.ClipY), ScaledFlash), __NFUN_171__(Canvas.ClipY, FlashOffsetY)));
			DrawMuzzleFlash(Canvas);
		}		
	}
	else
	{
		bSetFlashTime = false;
	}
	__NFUN_267__(__NFUN_215__(Instigator.Location, Instigator.CalcDrawOffset(self)));
	newRot = Instigator.GetViewRotation();
	// End:0x20E
	if(__NFUN_154__(hand, 0))
	{
		newRot.Roll = __NFUN_144__(2, default.Rotation.Roll);		
	}
	else
	{
		newRot.Roll = __NFUN_144__(default.Rotation.Roll, hand);
	}
	__NFUN_299__(newRot);
	Canvas.__NFUN_467__(self, false, false, DisplayFOV);
	return;
}
