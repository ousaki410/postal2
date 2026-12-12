Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.DrawMarkerOnMap'
function DrawMarkerOnMap()
{
	local @NULL Canvas;

	// End:0x1DF
	if(__NFUN_119__(Marker, none))
	{
		Canvas.Style = 1;
		Canvas.SetDrawColor(255, 255, 255);
		NearestFourByThree = __NFUN_171__(1.3333334, float(Canvas.SizeY));
		offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
		// End:0xA2
		if(__NFUN_129__(bEnableWidescreenStretch))
		{
			screen.X = __NFUN_174__(offsetX, __NFUN_171__(1.3333334, __NFUN_171__(MapX, ScaleY)));			
		}
		else
		{
			screen.X = __NFUN_171__(MapX, ScaleX);
		}
		screen.Y = __NFUN_171__(MapY, ScaleY);
		screen.Z = 0.0000000;
		world = ScreenToWorld(screen);
		__NFUN_221__(world, 2.0000000);
		ScaleFOVAdjust = __NFUN_172__(__NFUN_170__(ViewportOwner.Actor.FovAngle, float(2)), float(6400));
		Marker.SetDrawScale(__NFUN_171__(MarkerScale, ScaleFOVAdjust));
		ViewportOwner.Actor.PlayerCalcView(ViewTarget, CameraLocation, CameraRotation);
		Marker.__NFUN_267__(__NFUN_215__(CameraLocation, world));
		CameraRotation.Roll = int(__NFUN_174__(__NFUN_174__(float(PlayerYaw), __NFUN_171__(__NFUN_172__(DiffDeg, float(360)), float(65535))), float(16384)));
		Marker.__NFUN_299__(CameraRotation);
		Canvas.__NFUN_467__(Marker, false);		
	}
	else
	{
		__NFUN_232__("MapScreen.DrawMarkerOnMap(): Marker is None!");
	}
	return;
}
