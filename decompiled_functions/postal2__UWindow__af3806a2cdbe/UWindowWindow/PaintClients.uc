Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.PaintClients'
final function PaintClients()
{
	local @NULL C;

	OrgX = C.OrgX;
	OrgY = C.OrgY;
	ClipX = C.ClipX;
	ClipY = C.ClipY;
	Child = FirstChildWindow;
	J0x5B:

	// End:0x585 [Loop If]
	if(__NFUN_119__(Child, none))
	{
		Child.bUWindowActive = bUWindowActive;
		BeforeChildPaint(C);
		C.SetPos(0.0000000, 0.0000000);
		C.SpaceX = 0.0000000;
		C.SpaceY = 0.0000000;
		Child.BeforePaint(C, __NFUN_175__(X, Child.WinLeft), __NFUN_175__(Y, Child.WinTop));
		// End:0x120
		if(bLeaveOnscreen)
		{
			Child.bLeaveOnscreen = true;
		}
		// End:0x56E
		if(__NFUN_132__(bUWindowActive, Child.bLeaveOnscreen))
		{
			C.OrgX = __NFUN_174__(C.OrgX, __NFUN_171__(Child.WinLeft, Root.GUIScale));
			C.OrgY = __NFUN_174__(C.OrgY, __NFUN_171__(Child.WinTop, Root.GUIScale));
			// End:0x493
			if(__NFUN_129__(Child.bNoClip))
			{
				C.ClipX = __NFUN_171__(__NFUN_244__(__NFUN_175__(WinWidth, Child.WinLeft), Child.WinWidth), Root.GUIScale);
				C.ClipY = __NFUN_171__(__NFUN_244__(__NFUN_175__(WinHeight, Child.WinTop), Child.WinHeight), Root.GUIScale);
				Child.ClippingRegion.X = int(__NFUN_175__(float(ClippingRegion.X), Child.WinLeft));
				Child.ClippingRegion.Y = int(__NFUN_175__(float(ClippingRegion.Y), Child.WinTop));
				Child.ClippingRegion.W = ClippingRegion.W;
				Child.ClippingRegion.H = ClippingRegion.H;
				// End:0x349
				if(__NFUN_150__(Child.ClippingRegion.X, 0))
				{
					__NFUN_161__(Child.ClippingRegion.W, Child.ClippingRegion.X);
					Child.ClippingRegion.X = 0;
				}
				// End:0x39F
				if(__NFUN_150__(Child.ClippingRegion.Y, 0))
				{
					__NFUN_161__(Child.ClippingRegion.H, Child.ClippingRegion.Y);
					Child.ClippingRegion.Y = 0;
				}
				// End:0x419
				if(__NFUN_177__(float(Child.ClippingRegion.W), __NFUN_175__(Child.WinWidth, float(Child.ClippingRegion.X))))
				{
					Child.ClippingRegion.W = int(__NFUN_175__(Child.WinWidth, float(Child.ClippingRegion.X)));
				}
				// End:0x493
				if(__NFUN_177__(float(Child.ClippingRegion.H), __NFUN_175__(Child.WinHeight, float(Child.ClippingRegion.Y))))
				{
					Child.ClippingRegion.H = int(__NFUN_175__(Child.WinHeight, float(Child.ClippingRegion.Y)));
				}
			}
			// End:0x546
			if(__NFUN_130__(__NFUN_151__(Child.ClippingRegion.W, 0), __NFUN_151__(Child.ClippingRegion.H, 0)))
			{
				Child.WindowEvent(9, C, __NFUN_175__(X, Child.WinLeft), __NFUN_175__(Y, Child.WinTop), 0);
				Child.AfterPaint(C, __NFUN_175__(X, Child.WinLeft), __NFUN_175__(Y, Child.WinTop));
			}
			C.OrgX = OrgX;
			C.OrgY = OrgY;
		}
		Child = Child.NextSiblingWindow;
		// [Loop Continue]
		goto J0x5B;
	}
	C.ClipX = ClipX;
	C.ClipY = ClipY;
	return;
}
