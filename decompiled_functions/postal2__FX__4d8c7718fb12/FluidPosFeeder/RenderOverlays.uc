Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPosFeeder.RenderOverlays'
simulated event RenderOverlays()
{
	local @NULL Canvas;

	tempcolor.R = 255;
	tempcolor.G = 255;
	tempcolor.B = 255;
	i = 0;
	J0x2E:

	// End:0x9A [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(ArcPos.Length, 1)))
	{
		Canvas.DrawColor = tempcolor;
		usevect = ArcPos[i];
		usevect2 = ArcPos[__NFUN_146__(i, 1)];
		Canvas.__NFUN_483__(usevect, usevect2);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2E;
	}
	return;
}
