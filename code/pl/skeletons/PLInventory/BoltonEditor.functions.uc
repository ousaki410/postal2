// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.BoltonEditor.AllowNextWeapon

simulated function AllowNextWeapon()
{
	local bool ReturnValue;

	return false;
	return;
}

// obj decompile PLInventory.BoltonEditor.AllowPrevWeapon

simulated function AllowPrevWeapon()
{
	local bool ReturnValue;

	return false;
	return;
}

// obj decompile PLInventory.BoltonEditor.AltFire

simulated function AltFire()
{
	local float f;

	// End:0x45
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Bolton, none), __NFUN_151__(Bolton.Skins.Length, 0)), __NFUN_119__(DefaultTexture, none)))
	{
		Bolton.Skins[0] = DefaultTexture;
	}
	Bolton = none;
	return;
}

// obj decompile PLInventory.BoltonEditor.Fire

simulated function Fire()
{
	local float f;

	// End:0x45
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Bolton, none), __NFUN_151__(Bolton.Skins.Length, 0)), __NFUN_119__(DefaultTexture, none)))
	{
		Bolton.Skins[0] = DefaultTexture;
	}
	StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
	EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, Vector(Instigator.GetViewRotation())));
	Bolton = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0xF2
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Bolton, none), __NFUN_151__(Bolton.Skins.Length, 0)), __NFUN_119__(SelectedTexture, none)))
	{
		Bolton.Skins[0] = SelectedTexture;
	}
	return;
}

// obj decompile PLInventory.BoltonEditor.GetPropertyMode

function GetPropertyMode()
{
	local string ReturnValue;

	switch(CurrentProperty)
	{
		// End:0x1F
		case 0:
			return "PROP_DRAWSCALE_X";
		// End:0x37
		case 1:
			return "PROP_DRAWSCALE_Y";
		// End:0x4F
		case 2:
			return "PROP_DRAWSCALE_Z";
		// End:0x6F
		case 3:
			return "PROP_RELATIVE_LOCATION_X";
		// End:0x8F
		case 4:
			return "PROP_RELATIVE_LOCATION_Y";
		// End:0xAF
		case 5:
			return "PROP_RELATIVE_LOCATION_Z";
		// End:0xD3
		case 6:
			return "PROP_RELATIVE_ROTATION_PITCH";
		// End:0xF5
		case 7:
			return "PROP_RELATIVE_ROTATION_YAW";
		// End:0x118
		case 8:
			return "PROP_RELATIVE_ROTATION_ROLL";
		// End:0xFFFF
		default:
			return;
			break;
	}
}

// obj decompile PLInventory.BoltonEditor.RenderOverlays

simulated event RenderOverlays()
{
	local @NULL Canvas;

	super.RenderOverlays(Canvas);
	Canvas.Style = 1;
	Canvas.Font = DebugFont;
	Canvas.SetDrawColor(255, 200, 145, 255);
	Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
	Canvas.__NFUN_465__(__NFUN_112__("CurrentProperty: ", GetPropertyMode()));
	__NFUN_165__(offset);
	__NFUN_165__(offset);
	Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
	Canvas.__NFUN_465__(__NFUN_112__("Bolton: ", string(Bolton)));
	__NFUN_165__(offset);
	__NFUN_165__(offset);
	// End:0x585
	if(__NFUN_119__(Bolton, none))
	{
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("AttachmentBone: ", string(Bolton.AttachmentBone)));
		__NFUN_165__(offset);
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__("DrawScale3D: ");
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    X: ", string(Bolton.DrawScale3D.X)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Y: ", string(Bolton.DrawScale3D.Y)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Z: ", string(Bolton.DrawScale3D.Z)));
		__NFUN_165__(offset);
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__("RelativeLocation: ");
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    X: ", string(Bolton.RelativeLocation.X)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Y: ", string(Bolton.RelativeLocation.Y)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Z: ", string(Bolton.RelativeLocation.Z)));
		__NFUN_165__(offset);
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__("RelativeRotation: ");
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Pitch: ", string(Bolton.RelativeRotation.Pitch)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Yaw: ", string(Bolton.RelativeRotation.Yaw)));
		__NFUN_165__(offset);
		Canvas.SetPos(20.0000000, __NFUN_174__(20.0000000, float(__NFUN_144__(20, offset))));
		Canvas.__NFUN_465__(__NFUN_112__("    Roll: ", string(Bolton.RelativeRotation.Roll)));
		__NFUN_165__(offset);
		__NFUN_165__(offset);
	}
	return;
}

// obj decompile PLInventory.BoltonEditor.ZoomIn

simulated function ZoomIn()
{
	local @NULL VectProperty;

	// End:0x0D
	if(__NFUN_114__(Bolton, none))
	{
		return;
	}
	switch(CurrentProperty)
	{
		// End:0x55
		case 0:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_184__(VectProperty.X, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0x96
		case 1:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_184__(VectProperty.Y, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0xD7
		case 2:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_184__(VectProperty.Z, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0x118
		case 3:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_184__(VectProperty.X, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x159
		case 4:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_184__(VectProperty.Y, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x19A
		case 5:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_184__(VectProperty.Z, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x1DD
		case 6:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_161__(RotProperty.Pitch, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0x220
		case 7:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_161__(RotProperty.Yaw, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0x263
		case 8:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_161__(RotProperty.Roll, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLInventory.BoltonEditor.ZoomOut

simulated function ZoomOut()
{
	local @NULL VectProperty;

	// End:0x0D
	if(__NFUN_114__(Bolton, none))
	{
		return;
	}
	switch(CurrentProperty)
	{
		// End:0x55
		case 0:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_185__(VectProperty.X, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0x96
		case 1:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_185__(VectProperty.Y, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0xD7
		case 2:
			VectProperty = Bolton.DrawScale3D;
			__NFUN_185__(VectProperty.Z, DrawScaleStep);
			Bolton.SetDrawScale3D(VectProperty);
			// End:0x266
			break;
		// End:0x118
		case 3:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_185__(VectProperty.X, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x159
		case 4:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_185__(VectProperty.Y, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x19A
		case 5:
			VectProperty = Bolton.RelativeLocation;
			__NFUN_185__(VectProperty.Z, RelativeLocationStep);
			Bolton.SetRelativeLocation(VectProperty);
			// End:0x266
			break;
		// End:0x1DD
		case 6:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_162__(RotProperty.Pitch, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0x220
		case 7:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_162__(RotProperty.Yaw, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0x263
		case 8:
			RotProperty = Bolton.RelativeRotation;
			__NFUN_162__(RotProperty.Roll, int(RelativeRotationStep));
			Bolton.SetRelativeRotation(RotProperty);
			// End:0x266
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLInventory.BoltonEditor.dx

exec function dx()
{
	CurrentProperty = 0;
	return;
}

// obj decompile PLInventory.BoltonEditor.dy

exec function dy()
{
	CurrentProperty = 1;
	return;
}

// obj decompile PLInventory.BoltonEditor.dz

exec function dz()
{
	CurrentProperty = 2;
	return;
}

// obj decompile PLInventory.BoltonEditor.rlx

exec function rlx()
{
	CurrentProperty = 3;
	return;
}

// obj decompile PLInventory.BoltonEditor.rly

exec function rly()
{
	CurrentProperty = 4;
	return;
}

// obj decompile PLInventory.BoltonEditor.rlz

exec function rlz()
{
	CurrentProperty = 5;
	return;
}

// obj decompile PLInventory.BoltonEditor.rrp

exec function rrp()
{
	CurrentProperty = 6;
	return;
}

// obj decompile PLInventory.BoltonEditor.rrr

exec function rrr()
{
	CurrentProperty = 8;
	return;
}

// obj decompile PLInventory.BoltonEditor.rry

exec function rry()
{
	CurrentProperty = 7;
	return;
}
