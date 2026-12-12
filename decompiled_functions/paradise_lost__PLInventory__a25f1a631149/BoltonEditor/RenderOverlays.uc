Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BoltonEditor.RenderOverlays'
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
