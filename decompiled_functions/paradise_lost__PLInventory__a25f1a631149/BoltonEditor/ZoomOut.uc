Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BoltonEditor.ZoomOut'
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
