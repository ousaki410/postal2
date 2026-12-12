Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWWrapHUD.PostRender'
simulated event PostRender()
{
	local @NULL Canvas;

	// End:0x9F
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.CurrentScreen.ShouldDrawHUD()), __NFUN_129__(AreAnyRootWindowsRunning())))
	{
		// End:0x9F
		if(__NFUN_129__(PlayerOwner.bBehindView))
		{
			// End:0x9F
			if(__NFUN_130__(__NFUN_119__(AWPostalDude(PawnOwner), none), __NFUN_119__(AWPostalDude(PawnOwner).LeftHandBird, none)))
			{
				AWPostalDude(PawnOwner).LeftHandBird.RenderOverlays(Canvas);
			}
		}
	}
	super.PostRender(Canvas);
	return;
}
