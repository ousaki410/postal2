Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	// End:0x0B
	if(bDeleteMe)
	{
		return;
	}
	// End:0x18
	if(__NFUN_114__(Instigator, none))
	{
		return;
	}
	// End:0x45
	if(__NFUN_129__(P2Player(Instigator.Controller).bHUDCrosshair))
	{
		DrawCrossHair(Canvas);
	}
	PlayerOwner = PlayerController(Instigator.Controller);
	// End:0x95
	if(__NFUN_119__(PlayerOwner, none))
	{
		bPlayerOwner = true;
		hand = int(PlayerOwner.Handedness);
		// End:0x95
		if(__NFUN_154__(hand, 2))
		{
			return;
		}
	}
	// End:0x15C
	if(__NFUN_129__(bOverrideAutoFOV))
	{
		// End:0x15C
		if(__NFUN_181__(ControllerFOV, PlayerOwner.DefaultFOV))
		{
			ControllerFOV = PlayerOwner.DefaultFOV;
			Res = PlayerOwner.GetResolution();
			Aspect = __NFUN_172__(Res.X, Res.Y);
			// End:0x128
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
	// End:0x290
	if(__NFUN_130__(__NFUN_130__(bMuzzleFlash, bDrawMuzzleFlash), __NFUN_119__(MFTexture, none)))
	{
		// End:0x19E
		if(__NFUN_129__(bSetFlashTime))
		{
			bSetFlashTime = true;
			FlashTime = 0.0000000;			
		}
		else
		{
			// End:0x1BF
			if(__NFUN_179__(FlashTime, float(FlashMax)))
			{
				bMuzzleFlash = false;
				bDynamicLight = false;
			}
		}
		// End:0x28D
		if(bMuzzleFlash)
		{
			ScaledFlash = __NFUN_172__(__NFUN_171__(__NFUN_171__(__NFUN_171__(0.5000000, MuzzleFlashSize), MuzzleScale), Canvas.ClipX), 640.0000000);
			Canvas.SetPos(__NFUN_174__(__NFUN_175__(__NFUN_171__(0.5000000, Canvas.ClipX), ScaledFlash), __NFUN_171__(__NFUN_171__(Canvas.ClipX, float(hand)), FlashOffsetX)), __NFUN_174__(__NFUN_175__(__NFUN_171__(0.5000000, Canvas.ClipY), ScaledFlash), __NFUN_171__(Canvas.ClipY, FlashOffsetY)));
			DrawMuzzleFlash(Canvas);
			__NFUN_184__(FlashTime, 1.0000000);
		}		
	}
	else
	{
		bSetFlashTime = false;
	}
	// End:0x31F
	if(xDisplayOverwrite)
	{
		// End:0x2B9
		if(__NFUN_180__(xPreviousFOV, float(0)))
		{
			xPreviousFOV = DisplayFOV;
		}
		DisplayFOV = __NFUN_174__(xPreviousFOV, xDisplayFOV);
		PlayerViewOffset.X = __NFUN_174__(default.PlayerViewOffset.X, xOffsetX);
		PlayerViewOffset.Y = __NFUN_174__(default.PlayerViewOffset.Y, xOffsetY);
		PlayerViewOffset.Z = __NFUN_174__(default.PlayerViewOffset.Z, xOffsetZ);
	}
	Canvas.__NFUN_467__(none, false, true);
	__NFUN_267__(__NFUN_215__(Instigator.Location, Instigator.CalcDrawOffset(self)));
	newRot = Instigator.GetViewRotation();
	// End:0x38D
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
	// End:0x4D9
	if(__NFUN_154__(0, 1))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(TraceAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(TraceAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
		X = Vector(AdjustedAim);
		__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
		tempcolor.G = 255;
		Canvas.DrawColor = tempcolor;
		Canvas.__NFUN_483__(StartTrace, EndTrace);
	}
	return;
}
