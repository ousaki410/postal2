Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireMatch.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	tempcolor.B = 255;
	Canvas.DrawColor = tempcolor;
	usevect = Location;
	__NFUN_184__(usevect.Z, UseColRad);
	usevect2 = Location;
	__NFUN_185__(usevect2.Z, UseColRad);
	Canvas.__NFUN_483__(usevect, usevect2);
	tempcolor.R = 255;
	tempcolor.G = 0;
	tempcolor.B = 0;
	Canvas.DrawColor = tempcolor;
	usevect = Location;
	__NFUN_184__(usevect.X, UseColRad);
	usevect2 = Location;
	__NFUN_185__(usevect2.X, UseColRad);
	Canvas.__NFUN_483__(usevect, usevect2);
	return;
}
